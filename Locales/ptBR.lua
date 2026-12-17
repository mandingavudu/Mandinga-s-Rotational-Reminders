local _, MRR = ...

MRR:RegisterLocale("ptBR", {
    TEXT_TO_SPEECH = "Texto em Fala",
    ALERT_SOUND = "Som do aviso",
    IN_COMBAT_ONLY = "Apenas em combate",
    CDM_TRACKING_HINT = "Talvez seja necessário rastrear %s no Gerenciador de Recarga.",
    FORCE_COMBAT_ONLY = "Forçar apenas em combate",
    FORCE_COMBAT_ONLY_TOOLTIP = "Faz com que todos os lembretes toquem apenas em combate. Quando desativada, vale a configuração de cada lembrete.",
    DUPLICATE_SOUND_EFFECTS = "Duplicar sons sem TTS",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "Toca duas cópias simultâneas do efeito sonoro do addon para aumentar o volume. O texto em fala toca uma vez por aviso.",
    DECIMAL_SEPARATOR = ",",
    EXPIRATION_LEAD_TIME = "Tempo de antecedência",
    EXPIRATION_LEAD_TIME_TOOLTIP = "Define quantos segundos antes do fim de %s o aviso toca.",

    SHADOW_DANCE = "Dança das Sombras",
    SHADOW_BLADES = "Lâminas Sombrias",
    SHADOW_DANCE_TOOLTIP = "Toca um aviso quando %s termina e o efeito de %s permanece ativo.",

    IMPROVED_GARROTE = "Garrote Aprimorado",
    IMPROVED_GARROTE_TOOLTIP = "Toca um aviso antes de terminar o efeito de %s."
        .. " As opções de texto em fala (TTS) usam os nomes localizados de %s (padrão) e %s.",

    ROLL_THE_BONES = "Golpe de Sorte",
    LOADED_DICE = "Dados Viciados",
    ROLL_THE_BONES_TOOLTIP = "Avisa antes de o efeito de %s terminar se a habilidade estiver pronta."
        .. " Ao terminar a recarga ou, se a opção estiver ativada, ao entrar em combate, avisa se a habilidade estiver pronta e você estiver sem efeito ativo, no estágio 1 ou no estágio 2 com o bônus de %s ativo.",
    COMBAT_ENTRY_ALERT = "Avisar ao entrar em combate",
    COMBAT_ENTRY_ALERT_TOOLTIP = "Também verifica se o lembrete deve tocar ao entrar em combate.",
    COMBAT_ENTRY_DELAY = "Atraso ao entrar em combate",
    COMBAT_ENTRY_DELAY_TOOLTIP = "Aguarda esse tempo em segundos após entrar em combate. Sair de combate cancela o aviso pendente.",
    ROLL_THE_BONES_CAST_SOUND = "Som de %s",
    ROLL_THE_BONES_TTS = "Role",

    KEEP_IT_ROLLING = "Sorte Grande",
    KEEP_IT_ROLLING_TOOLTIP = "Avisa quando %s termina a recarga com um resultado de %s no estágio 3 ou superior,"
        .. " ou quando você obtém um resultado nesses estágios com a habilidade pronta."
        .. " Também avisa ao entrar em combate com a habilidade pronta e um resultado no estágio 3 ou superior ativo.",
    UNDERMINE = "Inframina",
    UNDERMINE_JACKPOT_SOUND = "Jackpot da %s",

    PREPARATION = "Preparação",
    ADRENALINE_RUSH = "Adrenalina",
    KILLING_SPREE = "Matança",
    BLADE_RUSH = "Ímpeto da Lâmina",
    BLADE_FLURRY = "Rajada de Lâminas",
    SPELL_READY_TOOLTIP = "Toca um aviso quando %s fica disponível novamente.",
    PREPARATION_TOOLTIP = "Verifica as recargas após você usar %s, %s ou %s. Avisa se %s estiver pronta e as três habilidades estiverem em recarga.",

    HAVOC = "Devastação",
    MAYHEM = "Massacre",
    HAVOC_READY_TOOLTIP = "Avisa quando %s está pronta para uso. %s é um talento passivo.",
    HAVOC_APPLIED_TOOLTIP = "Avisa quando %s é aplicada pelo feitiço ou por %s.",
    HAVOC_EXPIRED_TOOLTIP = "Avisa quando %s termina após ser aplicada pelo feitiço ou por %s.",
    MAYHEM_REFRESH = "Avisar ao renovar %s",
    MAYHEM_REFRESH_TOOLTIP = "Repete o aviso de aplicação quando %s renova um efeito ativo de %s.",

    FIERY_BRAND = "Marca Ardente",
    FIERY_BRAND_TOOLTIP = "Avisa quando o efeito de redução de dano de %s em você termina.",

    PET_HEALTH = "Vida do ajudante",
    PET_HEALTH_TOOLTIP = "Requer %s. Exibe um aviso exclusivamente visual quando a vida do seu ajudante fica abaixo do limite.",
    INFERNAL_BENEFICIARY = "Usufruto Infernal",
    PET_HEALTH_THRESHOLD = "Limite de vida",
    PET_HEALTH_SCALE = "Escala",
})
