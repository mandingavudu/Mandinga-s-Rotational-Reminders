local _, MRR = ...

local DESTRUCTION = 267
local HAVOC = 80240
local MAYHEM = 387506
local MAYHEM_AURA = 394087
local HAVOC_FILTER = "HARMFUL|PLAYER|INCLUDE_NAME_PLATE_ONLY"
local VIEWER_NAMES = { "BuffIconCooldownViewer", "BuffBarCooldownViewer" }

MRR.HAVOC_SPELL_ID = HAVOC
MRR.MAYHEM_SPELL_ID = MAYHEM
MRR.MAYHEM_AURA_SPELL_ID = MAYHEM_AURA

MRR.RegisterCooldownReminder(DESTRUCTION, "havocReady", HAVOC, function(sample)
    local wasMayhem = sample.havocMayhemSelected
    local mayhem = C_SpellBook.IsSpellKnown(MAYHEM)
    sample.havocMayhemSelected = mayhem
    return not mayhem and not wasMayhem and sample.recharged[HAVOC]
end)

local mode, previous, ticker
local updateQueued, mayhemUpdatedAt
local events = CreateFrame("Frame")

local function AuraSnapshot(unit, id, expiration)
    return {
        unit = unit,
        id = not issecretvalue(id) and type(id) == "number" and id or nil,
        expiresAt = not issecretvalue(expiration) and type(expiration) == "number"
            and expiration > 0 and expiration or nil,
    }
end

local function ReadAura(unit, api, ...)
    local ok, aura = pcall(api, ...)
    if ok and not issecretvalue(aura) then
        if type(aura) == "table" then
            return AuraSnapshot(unit, aura.auraInstanceID, aura.expirationTime)
        end
        return false
    end
end

local function ReadHavocOnUnit(unit, spellName)
    local attackable = UnitCanAttack("player", unit)
    if not issecretvalue(attackable) and attackable then
        return ReadAura(unit, C_UnitAuras.GetAuraDataBySpellName, unit, spellName, HAVOC_FILTER)
    end
end

local function ReadHavocFromNameplates()
    local name = MRR.GetReminderSpellName(HAVOC)
    if not name or C_Secrets.ShouldSpellAuraBeSecret(HAVOC) then
        return
    end
    local previousUnit = previous and previous.unit
    local previousAuraEnded
    for _, plate in pairs(C_NamePlate.GetNamePlates()) do
        if not plate:IsForbidden() and plate.GetUnit then
            local unit = plate:GetUnit()
            if not issecretvalue(unit) and unit then
                local aura = ReadHavocOnUnit(unit, name)
                if aura then
                    return aura
                end
                if aura == false and unit == previousUnit then
                    previousAuraEnded = true
                end
            end
        end
    end
    local targetAura = ReadHavocOnUnit("target", name)
    if targetAura then
        return targetAura
    end
    if not previous or previousAuraEnded or (targetAura == false and previousUnit == "target") then
        return false
    end
end

local function IsTrackedSpell(spellID)
    return not issecretvalue(spellID) and (spellID == mode or (mode == MAYHEM_AURA and spellID == MAYHEM))
end

local function MatchesViewerItem(item)
    if item:IsForbidden() then
        return false
    end
    local info = item:GetCooldownInfo()
    if issecretvalue(info) or type(info) ~= "table" then
        return false
    end
    if IsTrackedSpell(info.spellID) or IsTrackedSpell(info.overrideSpellID)
        or IsTrackedSpell(info.overrideTooltipSpellID) then
        return true
    end
    local linked = info.linkedSpellIDs
    if not issecretvalue(linked) and type(linked) == "table" then
        for _, spellID in ipairs(linked) do
            if IsTrackedSpell(spellID) then
                return true
            end
        end
    end
    return false
end

local function ReadViewer(viewer, unit)
    if viewer:IsForbidden() or not viewer:IsVisible() or viewer:IsEditing() then
        return
    end
    local foundInactive
    for item in viewer.itemFramePool:EnumerateActive() do
        if MatchesViewerItem(item) then
            local active = item:IsActive()
            local auraUnit = item:GetAuraDataUnit()
            if not issecretvalue(active) and active == false then
                foundInactive = true
            elseif not issecretvalue(active) and active == true and not issecretvalue(auraUnit) and auraUnit == unit then
                local data = item:GetAuraDataCached()
                local expiration = not issecretvalue(data) and type(data) == "table" and data.expirationTime
                return AuraSnapshot(unit, item.auraInstanceID, expiration)
            end
        end
    end
    return foundInactive and false
end

local function ReadTrackedAura(unit)
    local inactive
    for _, name in ipairs(VIEWER_NAMES) do
        local viewer = _G[name]
        if not issecretvalue(viewer) and viewer then
            -- Read Blizzard's cached values after its updates without touching its aura cache or frames.
            local ok, aura = pcall(ReadViewer, viewer, unit)
            if ok and aura then
                return aura
            elseif ok and aura == false then
                inactive = true
            end
        end
    end
    return inactive and false
end

local function ReadCurrentAura()
    if mode == MAYHEM_AURA then
        if not C_Secrets.ShouldSpellAuraBeSecret(MAYHEM_AURA) then
            local aura = ReadAura("player", C_UnitAuras.GetPlayerAuraBySpellID, MAYHEM_AURA)
            if aura ~= nil then
                return aura
            end
        end
        return ReadTrackedAura("player")
    end

    local aura = ReadHavocFromNameplates()
    if aura ~= nil then
        return aura
    end
    local tracked = ReadTrackedAura("target")
    if tracked or (tracked == false and (not previous or previous.unit == "target")) then
        return tracked
    end
end

local function PlayAlert(key)
    if MRR.settings[key .. "Enabled"] then
        MRR.PlayReminderAlert(key, HAVOC)
    end
end

local function Update()
    updateQueued = nil
    if not mode then
        return
    end
    local current = ReadCurrentAura()
    local updatedAt = mayhemUpdatedAt
    mayhemUpdatedAt = nil
    local now = GetTime()
    if current and current.expiresAt and current.expiresAt <= now then
        current = false
    elseif current == nil and previous and previous.expiresAt and previous.expiresAt <= now then
        current = false
    end
    if current == nil then
        return
    end

    if current then
        local replaced = previous and previous.id and current.id and current.id ~= previous.id
        if previous == false or (mode == HAVOC and replaced) then
            PlayAlert("havocApplied")
        elseif mode == MAYHEM_AURA and previous then
            local extended = current.expiresAt and previous.expiresAt and current.expiresAt > previous.expiresAt + 0.05
            local wasActive = not previous.expiresAt or previous.expiresAt > (updatedAt or now)
            if wasActive and (replaced or extended or (updatedAt and not current.expiresAt)) then
                if MRR.settings.mayhemRefreshEnabled then
                    PlayAlert("havocApplied")
                end
            elseif not wasActive and (replaced or extended) then
                PlayAlert("havocExpired")
                PlayAlert("havocApplied")
            end
        end
    elseif previous then
        PlayAlert("havocExpired")
    end
    previous = current
end

local function QueueUpdate()
    if mode and not updateQueued then
        updateQueued = true
        C_Timer.After(0, Update)
    end
end

function MRR.RefreshHavocTracking()
    local spec = GetSpecialization()
    local settings = MRR.settings
    local newMode
    if settings and (settings.havocAppliedEnabled or settings.havocExpiredEnabled) and spec
        and GetSpecializationInfo(spec) == DESTRUCTION and not UnitIsDeadOrGhost("player") then
        if C_SpellBook.IsSpellKnown(MAYHEM) then
            newMode = MAYHEM_AURA
        elseif C_SpellBook.IsSpellKnown(HAVOC) then
            newMode = HAVOC
        end
    end
    if newMode ~= mode then
        previous, mayhemUpdatedAt = nil, nil
        mode = newMode
        events:UnregisterEvent("UNIT_AURA")
        events:UnregisterEvent("NAME_PLATE_UNIT_REMOVED")
        events:UnregisterEvent("PLAYER_TARGET_CHANGED")
        if mode == MAYHEM_AURA then
            events:RegisterUnitEvent("UNIT_AURA", "player")
        elseif mode == HAVOC then
            events:RegisterEvent("UNIT_AURA")
            events:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
            events:RegisterEvent("PLAYER_TARGET_CHANGED")
        end
    end
    if mode and not ticker then
        ticker = C_Timer.NewTicker(0.2, QueueUpdate)
    elseif not mode and ticker then
        ticker:Cancel()
        ticker = nil
    end
    QueueUpdate()
end

events:RegisterEvent("PLAYER_ENTERING_WORLD")
events:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
events:RegisterEvent("SPELLS_CHANGED")
events:RegisterEvent("PLAYER_DEAD")
events:RegisterEvent("PLAYER_ALIVE")
events:RegisterEvent("PLAYER_UNGHOST")

events:SetScript("OnEvent", function(_, event, unit, update)
    if event == "UNIT_AURA" then
        if issecretvalue(unit) or type(unit) ~= "string" then
            return
        end
        if mode == MAYHEM_AURA and previous and previous.id and not issecretvalue(update)
            and type(update) == "table" then
            local ids = update.updatedAuraInstanceIDs
            if not issecretvalue(ids) and type(ids) == "table" then
                for _, id in ipairs(ids) do
                    if not issecretvalue(id) and id == previous.id then
                        mayhemUpdatedAt = GetTime()
                        break
                    end
                end
            end
        end
        if unit == "player" or unit == "target" or unit:match("^nameplate%d+$") then
            QueueUpdate()
        end
    elseif event == "PLAYER_TARGET_CHANGED" or event == "NAME_PLATE_UNIT_REMOVED" then
        local lostUnit = unit
        if event == "PLAYER_TARGET_CHANGED" then
            lostUnit = "target"
        end
        if previous and not issecretvalue(lostUnit) and previous.unit == lostUnit then
            -- Losing access to a unit does not end its debuff.
            previous.unit = nil
        end
        QueueUpdate()
    elseif event ~= "PLAYER_SPECIALIZATION_CHANGED" or (not issecretvalue(unit) and unit == "player") then
        if event == "PLAYER_ENTERING_WORLD" then
            previous, mayhemUpdatedAt = nil, nil
        end
        MRR.RefreshHavocTracking()
    end
end)
