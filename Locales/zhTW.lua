local _, MRR = ...

MRR:RegisterLocale("zhTW", {
    TEXT_TO_SPEECH = "文字轉語音",
    ALERT_SOUND = "提醒音效",
    IN_COMBAT_ONLY = "僅在戰鬥中",
    CDM_TRACKING_HINT = "你可能需要在冷卻時間管理員中追蹤%s。",
    FORCE_COMBAT_ONLY = "強制僅在戰鬥中提醒",
    FORCE_COMBAT_ONLY_TOOLTIP = "所有提醒僅在戰鬥中觸發。關閉後，各提醒會使用各自的設定。",
    DUPLICATE_SOUND_EFFECTS = "疊加播放非語音音效",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "同時播放兩份提醒音效以提高音量。每次提醒只播放一次文字轉語音。",
    DECIMAL_SEPARATOR = ".",
    EXPIRATION_LEAD_TIME = "結束前提醒（秒）",
    EXPIRATION_LEAD_TIME_TOOLTIP = "設定在%s結束前幾秒播放提醒。",

    SHADOW_DANCE = "暗影之舞",
    SHADOW_BLADES = "暗影之刃",
    SHADOW_DANCE_TOOLTIP = "%s結束時，如果%s仍然有效，就會播放提醒。",

    IMPROVED_GARROTE = "強化絞喉",
    GARROTE = "絞喉",
    IMPROVED_GARROTE_TOOLTIP = "在%s增益效果結束前播放提醒。"
        .. "文字轉語音可朗讀本地化的%s（預設）或%s技能名稱。",

    ROLL_THE_BONES = "命運之骰",
    LOADED_DICE = "灌鉛骰子",
    ROLL_THE_BONES_TOOLTIP = "如果%s可用，就會在增益效果結束前播放提醒。"
        .. "充能結束時，或啟用選項後進入戰鬥時，如果技能可用，且目前沒有擲骰結果、結果為第1階段，或結果為第2階段且%s有效，也會播放提醒。",
    COMBAT_ENTRY_ALERT = "進入戰鬥時提醒",
    COMBAT_ENTRY_ALERT_TOOLTIP = "進入戰鬥時也會檢查是否符合提醒條件。",
    COMBAT_ENTRY_DELAY = "進入戰鬥後延遲",
    COMBAT_ENTRY_DELAY_TOOLTIP = "進入戰鬥後等待設定的秒數。脫離戰鬥會取消待播放的提醒。",
    ROLL_THE_BONES_CAST_SOUND = "%s施放音效",
    ROLL_THE_BONES_TTS = "擲骰子",

    KEEP_IT_ROLLING = "骰個不停",
    KEEP_IT_ROLLING_TOOLTIP = "%s充能結束時，如果%s的第3階段或更高階段結果仍然有效，就會播放提醒。"
        .. "若技能已可用，擲出新的第3階段或更高階段結果時也會播放提醒。"
        .. "進入戰鬥時，若技能可用且有第3階段或更高階段結果生效，也會播放提醒。",
    KEEP_IT_ROLLING_TTS = "中大獎",
    UNDERMINE = "幽坑城",
    UNDERMINE_JACKPOT_SOUND = "%s中大獎音效",

    PREPARATION = "備戰",
    ADRENALINE_RUSH = "能量刺激",
    KILLING_SPREE = "狂舞殘殺",
    BLADE_RUSH = "劍刃猛攻",
    BLADE_FLURRY = "劍刃亂舞",
    SPELL_READY_TOOLTIP = "%s可以再次使用時播放提醒。",
    PREPARATION_TOOLTIP = "使用%s、%s或%s後檢查冷卻時間。"
        .. "如果%s可用，而且三個技能都在冷卻中，就會播放提醒。",

    HAVOC_READY_TOOLTIP = "%s可以再次施放時播放提醒。%s是被動天賦。",
    HAVOC_APPLIED_TOOLTIP = "%s由主動施放或透過%s施加時播放提醒。",
    HAVOC_EXPIRED_TOOLTIP = "%s效果結束時播放提醒，包括透過%s施加的效果。",
    MAYHEM_REFRESH = "%s刷新時提醒",
    MAYHEM_REFRESH_TOOLTIP = "%s刷新仍在生效的%s時，再次播放施加提醒。",

    FIERY_BRAND_TOOLTIP = "你身上的%s減傷效果結束時播放提醒。",

    PET_HEALTH = "寵物生命值",
    PET_HEALTH_TOOLTIP = "需要%s天賦。寵物生命值低於門檻時僅顯示視覺提醒。",
    PET_HEALTH_THRESHOLD = "生命值門檻",
    PET_HEALTH_SCALE = "縮放",
})
