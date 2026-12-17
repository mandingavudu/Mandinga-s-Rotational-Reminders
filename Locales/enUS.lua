local _, MRR = ...

MRR:RegisterLocale("enUS", {
    TEXT_TO_SPEECH = "Text-to-Speech",
    ALERT_SOUND = "Alert sound",
    IN_COMBAT_ONLY = "In combat only",
    CDM_TRACKING_HINT = "You may need to track %s in the Cooldown Manager.",
    FORCE_COMBAT_ONLY = "Force combat only",
    FORCE_COMBAT_ONLY_TOOLTIP = "Restricts all reminders to combat. When off, each reminder follows its own setting.",
    DUPLICATE_SOUND_EFFECTS = "Duplicate non-TTS sounds",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "Plays two simultaneous copies of each alert sound effect for extra volume. Text-to-speech plays once per alert.",
    DECIMAL_SEPARATOR = ".",
    EXPIRATION_LEAD_TIME = "Seconds before expiration",
    EXPIRATION_LEAD_TIME_TOOLTIP = "Sets how many seconds before %s expires the alert plays.",

    SHADOW_DANCE = "Shadow Dance",
    SHADOW_BLADES = "Shadow Blades",
    SHADOW_DANCE_TOOLTIP = "Plays an alert when %s ends while %s is still active.",

    IMPROVED_GARROTE = "Improved Garrote",
    GARROTE = "Garrote",
    IMPROVED_GARROTE_TOOLTIP = "Plays an alert before your %s buff expires."
        .. " The text-to-speech (TTS) options use the localized names of %s (default) and %s.",

    ROLL_THE_BONES = "Roll the Bones",
    LOADED_DICE = "Loaded Dice",
    ROLL_THE_BONES_TOOLTIP = "Alerts before the %s buff expires if the spell is ready."
        .. " On recharge or, if enabled, when you enter combat, it alerts if the spell is ready and you have no active roll, a stage 1 roll, or a stage 2 roll with %s active.",
    COMBAT_ENTRY_ALERT = "Alert on combat entry",
    COMBAT_ENTRY_ALERT_TOOLTIP = "Also checks whether to play this reminder when you enter combat.",
    COMBAT_ENTRY_DELAY = "Combat entry delay",
    COMBAT_ENTRY_DELAY_TOOLTIP = "Waits this many seconds after entering combat. Leaving combat cancels the pending entry alert.",
    ROLL_THE_BONES_CAST_SOUND = "%s cast sound",
    ROLL_THE_BONES_TTS = "Roll",

    KEEP_IT_ROLLING = "Keep It Rolling",
    KEEP_IT_ROLLING_TOOLTIP = "Alerts when %s finishes recharging with a stage 3 or higher %s roll,"
        .. " or when a new roll of stage 3 or higher is applied while the spell is ready."
        .. " Also alerts when you enter combat with the spell ready and a stage 3 or higher roll active.",
    KEEP_IT_ROLLING_TTS = "Jackpot",
    UNDERMINE = "Undermine",
    UNDERMINE_JACKPOT_SOUND = "%s Jackpot",

    PREPARATION = "Preparation",
    ADRENALINE_RUSH = "Adrenaline Rush",
    KILLING_SPREE = "Killing Spree",
    BLADE_RUSH = "Blade Rush",
    BLADE_FLURRY = "Blade Flurry",
    SPELL_READY_TOOLTIP = "Plays an alert when %s is ready again.",
    PREPARATION_TOOLTIP = "Checks after casting %s, %s, or %s. Alerts if %s is ready and all three spells are on cooldown.",

    HAVOC = "Havoc",
    MAYHEM = "Mayhem",
    HAVOC_READY_TOOLTIP = "Alerts when %s is ready to cast. %s is a passive talent.",
    HAVOC_APPLIED_TOOLTIP = "Alerts when %s is applied by the spell or by %s.",
    HAVOC_EXPIRED_TOOLTIP = "Alerts when %s ends after being applied by the spell or by %s.",
    MAYHEM_REFRESH = "Alert on %s refresh",
    MAYHEM_REFRESH_TOOLTIP = "Repeats the application alert when %s refreshes an active %s.",

    FIERY_BRAND = "Fiery Brand",
    FIERY_BRAND_TOOLTIP = "Alerts when the damage reduction buff from %s on you ends.",

    PET_HEALTH = "Pet health",
    PET_HEALTH_TOOLTIP = "Requires %s. Shows a visual-only warning when your pet's health is below the threshold.",
    INFERNAL_BENEFICIARY = "Infernal Beneficiary",
    PET_HEALTH_THRESHOLD = "Health threshold",
    PET_HEALTH_SCALE = "Scale",
})
