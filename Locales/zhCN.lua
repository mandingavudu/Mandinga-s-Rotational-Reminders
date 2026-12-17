local _, MRR = ...

MRR:RegisterLocale("zhCN", {
    TEXT_TO_SPEECH = "文本转语音",
    ALERT_SOUND = "提醒音效",
    IN_COMBAT_ONLY = "仅在战斗中",
    CDM_TRACKING_HINT = "你可能需要在冷却管理器中追踪%s。",
    FORCE_COMBAT_ONLY = "强制仅在战斗中提醒",
    FORCE_COMBAT_ONLY_TOOLTIP = "所有提醒仅在战斗中触发。关闭后，每个提醒将使用各自的设置。",
    DUPLICATE_SOUND_EFFECTS = "叠加播放非语音音效",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "同时播放两份提醒音效以提高音量。每次提醒只播放一次文本转语音。",
    DECIMAL_SEPARATOR = ".",
    EXPIRATION_LEAD_TIME = "结束前提醒（秒）",
    EXPIRATION_LEAD_TIME_TOOLTIP = "设置在%s结束前多少秒播放提醒。",

    SHADOW_DANCE = "暗影之舞",
    SHADOW_BLADES = "暗影之刃",
    SHADOW_DANCE_TOOLTIP = "%s结束时，如果%s仍然有效，则播放提醒。",

    IMPROVED_GARROTE = "强化锁喉",
    GARROTE = "锁喉",
    IMPROVED_GARROTE_TOOLTIP = "在%s增益效果结束前播放提醒。"
        .. "文本转语音可朗读本地化的%s（默认）或%s技能名称。",

    ROLL_THE_BONES = "命运骨骰",
    LOADED_DICE = "灌铅骰子",
    ROLL_THE_BONES_TOOLTIP = "如果%s可用，则在增益效果结束前播放提醒。"
        .. "充能结束时，或启用选项后进入战斗时，如果技能可用，也会在没有生效的掷骰结果、结果为1级或结果为2级且%s生效的情况下播放提醒。",
    COMBAT_ENTRY_ALERT = "进入战斗时提醒",
    COMBAT_ENTRY_ALERT_TOOLTIP = "进入战斗时也会检查是否符合提醒条件。",
    COMBAT_ENTRY_DELAY = "进入战斗后延迟",
    COMBAT_ENTRY_DELAY_TOOLTIP = "进入战斗后等待设定的秒数。脱离战斗会取消待播放的提醒。",
    ROLL_THE_BONES_CAST_SOUND = "%s施放音效",
    ROLL_THE_BONES_TTS = "掷骰子",

    KEEP_IT_ROLLING = "时运继延",
    KEEP_IT_ROLLING_TOOLTIP = "%s充能结束时，如果%s的3级或更高级结果仍然有效，则播放提醒。"
        .. "如果技能已可用，掷出新的3级或更高级结果时也会播放提醒。"
        .. "进入战斗时，如果技能可用且有3级或更高级结果生效，也会播放提醒。",
    KEEP_IT_ROLLING_TTS = "头奖",
    UNDERMINE = "安德麦",
    UNDERMINE_JACKPOT_SOUND = "%s头奖音效",

    PREPARATION = "伺机待发",
    ADRENALINE_RUSH = "冲动",
    KILLING_SPREE = "影舞步",
    BLADE_RUSH = "刀锋冲刺",
    BLADE_FLURRY = "剑刃乱舞",
    SPELL_READY_TOOLTIP = "%s可以再次使用时播放提醒。",
    PREPARATION_TOOLTIP = "使用%s、%s或%s后检查冷却时间。"
        .. "如果%s可用且三个技能都在冷却中，则播放提醒。",

    HAVOC_READY_TOOLTIP = "%s可以再次施放时播放提醒。%s是被动天赋。",
    HAVOC_APPLIED_TOOLTIP = "%s被主动施放或由%s施加后播放提醒。",
    HAVOC_EXPIRED_TOOLTIP = "%s效果结束时播放提醒，包括通过%s施加的效果。",
    MAYHEM_REFRESH = "%s刷新时提醒",
    MAYHEM_REFRESH_TOOLTIP = "%s刷新仍在生效的%s时，再次播放施加提醒。",

    FIERY_BRAND_TOOLTIP = "你身上的%s减伤效果结束时播放提醒。",

    PET_HEALTH = "宠物生命值",
    PET_HEALTH_TOOLTIP = "需要%s天赋。宠物生命值低于阈值时仅显示视觉提醒。",
    PET_HEALTH_THRESHOLD = "生命值阈值",
    PET_HEALTH_SCALE = "缩放",
})
