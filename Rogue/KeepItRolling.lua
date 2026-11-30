local _, MRR = ...

local OUTLAW = 260
local KEEP_IT_ROLLING = 381989

MRR.KEEP_IT_ROLLING_SPELL_ID = KEEP_IT_ROLLING

MRR.RegisterCooldownReminder(OUTLAW, "keepItRolling", KEEP_IT_ROLLING, function(sample)
    local roll = MRR.GetRollTheBonesChanges(sample)
    local ready = sample.ready[KEEP_IT_ROLLING]
    if roll.cast and roll.stage == nil then
        -- A visible stage may still be the previous roll when the cast succeeds.
        sample.keepRollPending = true
    end
    if roll.applied or sample.recharged[KEEP_IT_ROLLING] then
        sample.keepRollPending = true
    end
    if roll.active == false or (roll.stage and roll.stage < 3) or ready == false then
        sample.keepRollPending = nil
        return
    end
    if ready == true and (not roll.cast or roll.applied) and roll.active == true
        and roll.stage and roll.stage >= 3 and sample.keepRollPending then
        sample.keepRollPending = nil
        return Enum.CooldownViewerAlertEventType.Available
    end
end)
