local _, MRR = ...

MRR:RegisterLocale("deDE", {
    TEXT_TO_SPEECH = "Text zu Sprache",
    ALERT_SOUND = "Warnton",
    IN_COMBAT_ONLY = "Nur im Kampf",
    CDM_TRACKING_HINT = "Für %s kann die Verfolgung im Abklingzeitmanager erforderlich sein.",
    FORCE_COMBAT_ONLY = "Nur im Kampf erzwingen",
    FORCE_COMBAT_ONLY_TOOLTIP = "Beschränkt alle Erinnerungen auf den Kampf. Ist diese Option deaktiviert, gilt die jeweilige Einstellung der Erinnerung.",
    DUPLICATE_SOUND_EFFECTS = "Warntöne ohne Sprachausgabe doppelt abspielen",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "Spielt jeden Warnton zweimal gleichzeitig ab, um ihn lauter zu machen. Die Sprachausgabe erfolgt einmal pro Warnung.",
    DECIMAL_SEPARATOR = ",",
    EXPIRATION_LEAD_TIME = "Sekunden vor Ablauf",
    EXPIRATION_LEAD_TIME_TOOLTIP = "Legt fest, wie viele Sekunden vor Ablauf von %s die Warnung ertönt.",

    SHADOW_DANCE = "Schattentanz",
    SHADOW_BLADES = "Schattenklingen",
    SHADOW_DANCE_TOOLTIP = "Warnt, wenn %s endet und %s noch aktiv ist.",

    IMPROVED_GARROTE = "Verbessertes Erdrosseln",
    GARROTE = "Erdrosseln",
    IMPROVED_GARROTE_TOOLTIP = "Warnt, bevor Euer Stärkungseffekt durch %s endet."
        .. " Die Sprachausgabe verwendet die lokalisierten Namen von %s (Standard) und %s.",

    ROLL_THE_BONES = "Schicksalswürfel",
    LOADED_DICE = "Gezinkte Würfel",
    ROLL_THE_BONES_TOOLTIP = "Warnt vor Ablauf des Stärkungseffekts von %s, wenn die Fähigkeit bereit ist."
        .. " Warnt nach Ablauf der Aufladezeit oder bei aktivierter Option zu Kampfbeginn, falls die Fähigkeit bereit ist und kein Würfelergebnis aktiv ist, ein Ergebnis der Stufe 1 aktiv ist oder ein Ergebnis der Stufe 2 zusammen mit %s aktiv ist.",
    COMBAT_ENTRY_ALERT = "Warnung bei Kampfbeginn",
    COMBAT_ENTRY_ALERT_TOOLTIP = "Prüft auch zu Kampfbeginn, ob die Warnung abgespielt werden soll.",
    COMBAT_ENTRY_DELAY = "Verzögerung bei Kampfbeginn",
    COMBAT_ENTRY_DELAY_TOOLTIP = "Wartet nach Kampfbeginn die eingestellte Zeit in Sekunden. Das Verlassen des Kampfes bricht die ausstehende Warnung ab.",
    ROLL_THE_BONES_CAST_SOUND = "Zaubergeräusch von %s",
    ROLL_THE_BONES_TTS = "Würfeln",

    KEEP_IT_ROLLING = "Großer Wurf",
    KEEP_IT_ROLLING_TOOLTIP = "Warnt, wenn %s wieder bereit ist und ein Ergebnis von %s der Stufe 3 oder höher aktiv ist."
        .. " Warnt auch bei einem neuen Ergebnis der Stufe 3 oder höher, wenn die Fähigkeit bereit ist."
        .. " Warnt ebenfalls bei Kampfbeginn, wenn die Fähigkeit bereit und ein Ergebnis der Stufe 3 oder höher aktiv ist.",
    KEEP_IT_ROLLING_TTS = "Volltreffer",
    UNDERMINE = "Lorenhall",
    UNDERMINE_JACKPOT_SOUND = "Volltreffer aus %s",

    PREPARATION = "Vorbereitung",
    ADRENALINE_RUSH = "Adrenalinrausch",
    KILLING_SPREE = "Mordlust",
    BLADE_RUSH = "Klingenansturm",
    BLADE_FLURRY = "Klingenwirbel",
    SPELL_READY_TOOLTIP = "Spielt einen Warnton ab, sobald %s wieder bereit ist.",
    PREPARATION_TOOLTIP = "Prüft nach dem Einsatz von %s, %s oder %s die Abklingzeiten."
        .. " Warnt, wenn %s bereit ist und alle drei Fähigkeiten Abklingzeit haben.",

    HAVOC_READY_TOOLTIP = "Warnt, wenn %s wieder einsatzbereit ist. %s ist ein passives Talent.",
    HAVOC_APPLIED_TOOLTIP = "Warnt, wenn %s durch den Zauber oder durch %s angewendet wird.",
    HAVOC_EXPIRED_TOOLTIP = "Warnt, wenn %s nach der Anwendung durch den Zauber oder durch %s endet.",
    MAYHEM_REFRESH = "Bei Erneuerung durch %s warnen",
    MAYHEM_REFRESH_TOOLTIP = "Wiederholt die Anwendungswarnung, wenn %s ein aktives %s erneuert.",

    FIERY_BRAND_TOOLTIP = "Warnt, wenn der defensive Effekt von %s auf Euch endet.",

    PET_HEALTH = "Begleiterleben",
    PET_HEALTH_TOOLTIP = "Erfordert %s. Zeigt eine rein visuelle Warnung an, wenn das Leben Eures Begleiters unter dem Schwellenwert liegt.",
    PET_HEALTH_THRESHOLD = "Lebensschwelle",
    PET_HEALTH_SCALE = "Skalierung",
})
