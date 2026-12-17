local _, MRR = ...

MRR:RegisterLocale("frFR", {
    TEXT_TO_SPEECH = "Synthèse vocale",
    ALERT_SOUND = "Son d’alerte",
    IN_COMBAT_ONLY = "En combat uniquement",
    CDM_TRACKING_HINT = "Vous devrez peut-être suivre %s dans le gestionnaire de temps de recharge.",
    FORCE_COMBAT_ONLY = "Forcer en combat uniquement",
    FORCE_COMBAT_ONLY_TOOLTIP = "Limite tous les rappels au combat. Si cette option est désactivée, le réglage de chaque rappel s’applique.",
    DUPLICATE_SOUND_EFFECTS = "Doubler les sons sans synthèse vocale",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "Joue chaque effet sonore d’alerte deux fois simultanément pour augmenter son volume. La synthèse vocale ne se lance qu’une fois par alerte.",
    DECIMAL_SEPARATOR = ",",
    EXPIRATION_LEAD_TIME = "Secondes avant la fin de l’effet",
    EXPIRATION_LEAD_TIME_TOOLTIP = "Définit combien de secondes avant la fin de l’effet de %s l’alerte se déclenche.",

    SHADOW_DANCE = "Danse de l’ombre",
    SHADOW_BLADES = "Lames de l’ombre",
    SHADOW_DANCE_TOOLTIP = "Joue une alerte quand l’effet de %s prend fin alors que celui de %s est encore actif.",

    IMPROVED_GARROTE = "Garrot amélioré",
    GARROTE = "Garrot",
    IMPROVED_GARROTE_TOOLTIP = "Joue une alerte avant la fin de l’effet de %s."
        .. " Les options de synthèse vocale utilisent les noms localisés de %s (par défaut) et de %s.",

    ROLL_THE_BONES = "Jet d’osselets",
    LOADED_DICE = "Dés pipés",
    ROLL_THE_BONES_TOOLTIP = "Vous avertit avant la fin de l’effet de %s si la technique est disponible."
        .. " À la fin de la recharge ou, si l’option est activée, en entrant en combat, vous avertit si la technique est disponible et qu’aucun résultat n’est actif, qu’un résultat de niveau 1 est actif ou qu’un résultat de niveau 2 est actif avec %s.",
    COMBAT_ENTRY_ALERT = "Alerte en entrant en combat",
    COMBAT_ENTRY_ALERT_TOOLTIP = "Vérifie aussi s’il faut jouer le rappel à l’entrée en combat.",
    COMBAT_ENTRY_DELAY = "Délai à l’entrée en combat",
    COMBAT_ENTRY_DELAY_TOOLTIP = "Attend ce nombre de secondes à l’entrée en combat. Quitter le combat annule l’alerte en attente.",
    ROLL_THE_BONES_CAST_SOUND = "Son de lancement de %s",
    ROLL_THE_BONES_TTS = "Lance les dés",

    KEEP_IT_ROLLING = "Osselets relancés",
    KEEP_IT_ROLLING_TOOLTIP = "Vous avertit quand %s est de nouveau disponible avec un résultat de %s de niveau 3 ou plus,"
        .. " ou lorsqu’un nouveau résultat de niveau 3 ou plus est obtenu alors que la technique est disponible."
        .. " Vous avertit aussi à l’entrée en combat si la technique est disponible et qu’un résultat de niveau 3 ou plus est actif.",
    KEEP_IT_ROLLING_TTS = "Jackpot",
    UNDERMINE = "Terremine",
    UNDERMINE_JACKPOT_SOUND = "Jackpot de %s",

    PREPARATION = "Préparation",
    ADRENALINE_RUSH = "Poussée d'adrénaline",
    KILLING_SPREE = "Série meurtrière",
    BLADE_RUSH = "Volée de lames",
    BLADE_FLURRY = "Déluge de lames",
    SPELL_READY_TOOLTIP = "Joue une alerte lorsque %s est de nouveau disponible.",
    PREPARATION_TOOLTIP = "Vérifie les temps de recharge après l’utilisation de %s, de %s ou de %s."
        .. " Vous avertit si %s est disponible et que les trois techniques sont en cours de recharge.",

    HAVOC_READY_TOOLTIP = "Vous avertit quand vous pouvez de nouveau lancer %s. %s est un talent passif.",
    HAVOC_APPLIED_TOOLTIP = "Vous avertit quand %s est appliqué par le sort ou par %s.",
    HAVOC_EXPIRED_TOOLTIP = "Vous avertit quand %s prend fin après avoir été appliqué par le sort ou par %s.",
    MAYHEM_REFRESH = "Alerte au rafraîchissement de %s",
    MAYHEM_REFRESH_TOOLTIP = "Répète l’alerte d’application quand %s rafraîchit un effet actif de %s.",

    FIERY_BRAND_TOOLTIP = "Vous avertit quand l’effet de réduction des dégâts que vous confère %s prend fin.",

    PET_HEALTH = "Vie du familier",
    PET_HEALTH_TOOLTIP = "Nécessite %s. Affiche une alerte uniquement visuelle lorsque les points de vie de votre familier sont inférieurs au seuil.",
    PET_HEALTH_THRESHOLD = "Seuil de vie",
    PET_HEALTH_SCALE = "Échelle",
})
