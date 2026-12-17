local _, MRR = ...

MRR:RegisterLocale("esMX", {
    TEXT_TO_SPEECH = "Texto a voz",
    ALERT_SOUND = "Sonido de alerta",
    IN_COMBAT_ONLY = "Solo en combate",
    CDM_TRACKING_HINT = "Es posible que necesites rastrear %s en el administrador de habilidades.",
    FORCE_COMBAT_ONLY = "Forzar solo en combate",
    FORCE_COMBAT_ONLY_TOOLTIP = "Limita todos los recordatorios al combate. Si se desactiva, se aplica la configuración de cada recordatorio.",
    DUPLICATE_SOUND_EFFECTS = "Duplicar sonidos sin texto a voz",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "Reproduce dos copias simultáneas de cada efecto de sonido de alerta para aumentar el volumen. El texto a voz se reproduce una vez por alerta.",
    DECIMAL_SEPARATOR = ".",
    EXPIRATION_LEAD_TIME = "Segundos antes de que termine",
    EXPIRATION_LEAD_TIME_TOOLTIP = "Ajusta cuántos segundos antes de que termine %s suena la alerta.",

    SHADOW_DANCE = "Danza de las Sombras",
    SHADOW_BLADES = "Hojas de las Sombras",
    SHADOW_DANCE_TOOLTIP = "Reproduce una alerta cuando termina %s mientras el efecto de %s sigue activo.",

    IMPROVED_GARROTE = "Garrote mejorado",
    GARROTE = "Garrote",
    IMPROVED_GARROTE_TOOLTIP = "Reproduce una alerta antes de que termine tu beneficio de %s."
        .. " Las opciones de texto a voz usan los nombres localizados de %s (predeterminado) y %s.",

    ROLL_THE_BONES = "Lanzar huesos",
    LOADED_DICE = "Dado cargado",
    ROLL_THE_BONES_TOOLTIP = "Avisa antes de que termine el beneficio de %s si la habilidad está disponible."
        .. " Al terminar la recarga o, si está activada la opción, al entrar en combate, avisa si la habilidad está disponible y no tienes una tirada activa, tienes una de nivel 1 o tienes una de nivel 2 con %s activo.",
    COMBAT_ENTRY_ALERT = "Avisar al entrar en combate",
    COMBAT_ENTRY_ALERT_TOOLTIP = "Comprueba también si debe sonar el recordatorio al entrar en combate.",
    COMBAT_ENTRY_DELAY = "Retraso al entrar en combate",
    COMBAT_ENTRY_DELAY_TOOLTIP = "Espera este número de segundos al entrar en combate. Salir del combate cancela el aviso pendiente.",
    ROLL_THE_BONES_CAST_SOUND = "Sonido al usar %s",
    ROLL_THE_BONES_TTS = "Lanza los dados",

    KEEP_IT_ROLLING = "Huesos fuertes",
    KEEP_IT_ROLLING_TOOLTIP = "Avisa cuando %s termina de recargarse con una tirada de %s de nivel 3 o superior,"
        .. " o cuando obtienes una tirada nueva de nivel 3 o superior con la habilidad disponible."
        .. " También avisa al entrar en combate con la habilidad disponible y una tirada activa de nivel 3 o superior.",
    KEEP_IT_ROLLING_TTS = "Premio",
    UNDERMINE = "Minahonda",
    UNDERMINE_JACKPOT_SOUND = "Premio de %s",

    PREPARATION = "Preparación",
    ADRENALINE_RUSH = "Subidón de adrenalina",
    KILLING_SPREE = "Asesinato múltiple",
    BLADE_RUSH = "Carga de hojas",
    BLADE_FLURRY = "Aluvión de acero",
    SPELL_READY_TOOLTIP = "Reproduce una alerta cuando %s vuelve a estar disponible.",
    PREPARATION_TOOLTIP = "Revisa los tiempos de reutilización después de usar %s, %s o %s."
        .. " Avisa si %s está disponible y las tres habilidades están en tiempo de reutilización.",

    HAVOC_READY_TOOLTIP = "Avisa cuando puedes lanzar %s de nuevo. %s es un talento pasivo.",
    HAVOC_APPLIED_TOOLTIP = "Avisa cuando %s se aplica mediante el hechizo o mediante %s.",
    HAVOC_EXPIRED_TOOLTIP = "Avisa cuando %s termina tras aplicarse mediante el hechizo o mediante %s.",
    MAYHEM_REFRESH = "Avisar al renovar %s",
    MAYHEM_REFRESH_TOOLTIP = "Repite el aviso de aplicación cuando %s renueva un efecto activo de %s.",

    FIERY_BRAND_TOOLTIP = "Avisa cuando termina la reducción de daño que te otorga %s.",

    PET_HEALTH = "Salud de la mascota",
    PET_HEALTH_TOOLTIP = "Requiere %s. Muestra una alerta exclusivamente visual cuando la salud de tu mascota está por debajo del umbral.",
    PET_HEALTH_THRESHOLD = "Umbral de salud",
    PET_HEALTH_SCALE = "Escala",
})
