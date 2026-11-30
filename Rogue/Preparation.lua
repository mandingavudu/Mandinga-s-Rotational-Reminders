local _, MRR = ...

local OUTLAW = 260
local PREPARATION = 1277933

local preparationCooldowns = {
    MRR.ADRENALINE_RUSH_SPELL_ID,
    MRR.KILLING_SPREE_SPELL_ID,
    MRR.BLADE_RUSH_SPELL_ID,
}

MRR.preparationSpellID = PREPARATION
MRR.preparationCooldownSpellIDs = preparationCooldowns

local function GetPreparationAlert(sample)
    local now = GetTime()
    for _, spellID in ipairs(preparationCooldowns) do
        if sample.casts[spellID] then
            -- Allow the cast's cooldown updates to reach the client before checking.
            sample.preparationCheckUntil = now + 0.5
            break
        end
    end
    if not sample.preparationCheckUntil then
        return
    end
    if sample.preparationCheckUntil < now or sample.ready[PREPARATION] == false then
        sample.preparationCheckUntil = nil
        return
    end
    if sample.ready[PREPARATION] ~= true then
        return
    end
    for _, spellID in ipairs(preparationCooldowns) do
        if sample.ready[spellID] ~= false then
            return
        end
    end
    sample.preparationCheckUntil = nil
    return Enum.CooldownViewerAlertEventType.Available
end

MRR.RegisterCooldownReminder(OUTLAW, "preparation", PREPARATION, GetPreparationAlert, preparationCooldowns)
