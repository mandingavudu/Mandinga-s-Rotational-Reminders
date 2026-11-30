local _, MRR = ...

local OUTLAW = 260

MRR.BLADE_FLURRY_SPELL_ID = 13877
MRR.BLADE_RUSH_SPELL_ID = 271877
MRR.KILLING_SPREE_SPELL_ID = 51690
MRR.ADRENALINE_RUSH_SPELL_ID = 13750

MRR.OUTLAW_READY_REMINDERS = {
    { key = "bladeFlurry", variable = "BLADE_FLURRY", spellID = MRR.BLADE_FLURRY_SPELL_ID },
    { key = "bladeRush", variable = "BLADE_RUSH", spellID = MRR.BLADE_RUSH_SPELL_ID },
    { key = "killingSpree", variable = "KILLING_SPREE", spellID = MRR.KILLING_SPREE_SPELL_ID },
    { key = "adrenalineRush", variable = "ADRENALINE_RUSH", spellID = MRR.ADRENALINE_RUSH_SPELL_ID },
}

for _, reminder in ipairs(MRR.OUTLAW_READY_REMINDERS) do
    local spellID = reminder.spellID
    MRR.RegisterCooldownReminder(OUTLAW, reminder.key, spellID, function(sample)
        return sample.recharged[spellID]
    end)
end
