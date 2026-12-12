local _, MRR = ...

local VENGEANCE = 581
local FIERY_BRAND = 204021
local FIERY_BRAND_AURA = 207771
local SECONDARY_FIERY_BRAND_AURA = 207744
local VIEWER_NAMES = { "BuffIconCooldownViewer", "BuffBarCooldownViewer" }

MRR.FIERY_BRAND_SPELL_ID = FIERY_BRAND
MRR.FIERY_BRAND_AURA_SPELL_IDS = { FIERY_BRAND_AURA, SECONDARY_FIERY_BRAND_AURA }

local function IsBrandSpell(spellID)
    return not issecretvalue(spellID)
        and (spellID == FIERY_BRAND or spellID == FIERY_BRAND_AURA or spellID == SECONDARY_FIERY_BRAND_AURA)
end

local function ReadPlayerBuff()
    local name = MRR.GetReminderSpellName(FIERY_BRAND)
    if not name then
        return
    end
    local ok, aura = pcall(C_UnitAuras.GetAuraDataBySpellName, "player", name, "HELPFUL|PLAYER")
    if not ok or issecretvalue(aura) then
        return
    end
    if type(aura) == "table" then
        if IsBrandSpell(aura.spellId) then
            return true
        end
        return
    end
    if not C_Secrets.ShouldSpellAuraBeSecret(FIERY_BRAND_AURA)
        and not C_Secrets.ShouldSpellAuraBeSecret(SECONDARY_FIERY_BRAND_AURA) then
        return false
    end
end

local function IsBrandTracker(item)
    if item:IsForbidden() then
        return false
    end
    local info = item:GetCooldownInfo()
    if issecretvalue(info) or type(info) ~= "table" then
        return false
    end
    if IsBrandSpell(info.spellID) or IsBrandSpell(info.overrideSpellID)
        or IsBrandSpell(info.overrideTooltipSpellID) then
        return true
    end
    local linked = info.linkedSpellIDs
    if not issecretvalue(linked) and type(linked) == "table" then
        for _, spellID in ipairs(linked) do
            if IsBrandSpell(spellID) then
                return true
            end
        end
    end
    return false
end

local function ReadViewerBuff(viewer)
    if viewer:IsForbidden() or not viewer:IsVisible() or viewer:IsEditing() then
        return
    end
    local inactive
    for item in viewer.itemFramePool:EnumerateActive() do
        if IsBrandTracker(item) then
            local active = item:IsActive()
            if not issecretvalue(active) and active == false then
                inactive = false
            elseif not issecretvalue(active) and active == true then
                local unit = item:GetAuraDataUnit()
                if not issecretvalue(unit) then
                    if unit == "target" then
                        -- The viewer checks player first, then target if it finds no matching player aura.
                        inactive = false
                    elseif unit == "player" then
                        local aura = item:GetAuraDataCached()
                        local helpful = not issecretvalue(aura) and type(aura) == "table" and aura.isHelpful
                        if not issecretvalue(helpful) and helpful == true then
                            return true
                        end
                    end
                end
            end
        end
    end
    return inactive
end

local function ReadBuff()
    local active = ReadPlayerBuff()
    if active ~= nil then
        return active
    end
    local inactive
    for _, name in ipairs(VIEWER_NAMES) do
        local viewer = _G[name]
        if not issecretvalue(viewer) and viewer then
            -- Only read cached state. Refreshing the viewer here can taint Blizzard's aura cache.
            local ok, tracked = pcall(ReadViewerBuff, viewer)
            if ok and tracked == true then
                return true
            elseif ok and tracked == false then
                inactive = false
            end
        end
    end
    return inactive
end

MRR.RegisterCooldownReminder(VENGEANCE, "fieryBrand", FIERY_BRAND, function(sample)
    local active = ReadBuff()
    if active == nil then
        return
    end
    local expired = sample.fieryBrandActive == true and active == false
    sample.fieryBrandActive = active
    return expired
end)
