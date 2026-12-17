local _, MRR = ...

local INFERNAL_BENEFICIARY = 1265810
local DRAIN_LIFE = 234153

MRR.INFERNAL_BENEFICIARY_SPELL_ID = INFERNAL_BENEFICIARY
MRR.DEFAULT_PET_HEALTH_THRESHOLD = 30
MRR.DEFAULT_PET_HEALTH_SCALE = 100

local events = CreateFrame("Frame")
local visualAlert, opacityCurve, visualThreshold

local function IsWarlock()
    local _, class = UnitClass("player")
    return class == "WARLOCK"
end

local function HideVisualAlert()
    if visualAlert then
        visualAlert:Hide()
    end
end

function MRR.ApplyPetHealthScale()
    if visualAlert then
        local scale = MRR.settings.petHealthScale / 100
        visualAlert:SetScale(scale)
        -- Keep the alert centered at the same screen position when its scale changes.
        visualAlert:SetPoint("CENTER", UIParent, "CENTER", 0, 130 / scale)
    end
end

local function UpdateVisualAlert(threshold)
    if not visualAlert then
        visualAlert = CreateFrame("Frame", nil, UIParent)
        visualAlert:SetSize(320, 84)
        visualAlert:SetFrameStrata("HIGH")
        MRR.ApplyPetHealthScale()

        local text = visualAlert:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        text:SetPoint("TOP")
        text:SetText("!!!HEAL YOUR PET!!!")
        text:SetTextColor(1, 0.3, 0.25)

        local icon = visualAlert:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("TOP", text, "BOTTOM", 0, -8)
        icon:SetSize(48, 48)
        icon:SetTexture(C_Spell.GetSpellTexture(DRAIN_LIFE))
    end

    if visualThreshold ~= threshold then
        opacityCurve = C_CurveUtil.CreateCurve()
        opacityCurve:SetType(Enum.LuaCurveType.Step)
        opacityCurve:AddPoint(0, 1)
        opacityCurve:AddPoint(threshold / 100, 0)
        visualThreshold = threshold
    end
    -- Pass the curve's result straight to the frame so secret pet HP can still be displayed.
    visualAlert:SetAlpha(UnitHealthPercent("pet", false, opacityCurve))
    visualAlert:Show()
end

function MRR.CheckPetHealth()
    local settings = MRR.settings
    if not settings.petHealthEnabled or not IsWarlock() or not C_SpellBook.IsSpellKnown(INFERNAL_BENEFICIARY)
        or not MRR.CanPlayReminder("petHealth") then
        HideVisualAlert()
        return
    end

    local exists = UnitExists("pet")
    if issecretvalue(exists) or not exists or UnitIsDeadOrGhost("pet") then
        HideVisualAlert()
        return
    end

    UpdateVisualAlert(settings.petHealthThreshold)
end

function MRR.RefreshPetHealthTracking()
    HideVisualAlert()
    events:UnregisterAllEvents()
    if MRR.settings.petHealthEnabled and IsWarlock() then
        events:RegisterUnitEvent("UNIT_HEALTH", "pet")
        events:RegisterUnitEvent("UNIT_MAXHEALTH", "pet")
        events:RegisterUnitEvent("UNIT_PET", "player")
        events:RegisterEvent("PLAYER_ENTERING_WORLD")
        events:RegisterEvent("PLAYER_REGEN_DISABLED")
        events:RegisterEvent("PLAYER_REGEN_ENABLED")
        events:RegisterEvent("ADDON_RESTRICTION_STATE_CHANGED")
        events:RegisterEvent("SPELLS_CHANGED")
        events:RegisterEvent("TRAIT_CONFIG_UPDATED")
        MRR.CheckPetHealth()
    end
end

events:SetScript("OnEvent", MRR.CheckPetHealth)
