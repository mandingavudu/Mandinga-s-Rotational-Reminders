local _, MRR = ...

MRR:RegisterLocale("koKR", {
    TEXT_TO_SPEECH = "텍스트 음성 변환",
    ALERT_SOUND = "경고음",
    IN_COMBAT_ONLY = "전투 중에만",
    CDM_TRACKING_HINT = "재사용 대기시간 관리자에서 %s 추적이 필요할 수 있습니다.",
    FORCE_COMBAT_ONLY = "전투 중에만 알림 강제",
    FORCE_COMBAT_ONLY_TOOLTIP = "모든 알림을 전투 중에만 재생합니다. 끄면 각 알림의 개별 설정이 적용됩니다.",
    DUPLICATE_SOUND_EFFECTS = "음성 안내 외 경고음 겹쳐 재생",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "각 경고음을 동시에 두 번 재생하여 소리를 키웁니다. 텍스트 음성 변환은 알림당 한 번만 재생됩니다.",
    DECIMAL_SEPARATOR = ".",
    EXPIRATION_LEAD_TIME = "효과 종료 전 알림 시간(초)",
    EXPIRATION_LEAD_TIME_TOOLTIP = "%s 효과가 끝나기 몇 초 전에 알릴지 설정합니다.",

    SHADOW_DANCE = "어둠의 춤",
    SHADOW_BLADES = "어둠의 칼날",
    SHADOW_DANCE_TOOLTIP = "%s 효과가 끝날 때 %s 효과가 아직 활성화되어 있으면 알립니다.",

    IMPROVED_GARROTE = "목조르기 연마",
    GARROTE = "목조르기",
    IMPROVED_GARROTE_TOOLTIP = "%s 강화 효과가 끝나기 전에 알립니다."
        .. " 음성 안내는 현재 언어의 %s(기본값) 또는 %s 이름을 읽습니다.",

    ROLL_THE_BONES = "뼈주사위",
    LOADED_DICE = "납 주사위",
    ROLL_THE_BONES_TOOLTIP = "%s 사용이 가능하면 강화 효과가 끝나기 전에 알립니다."
        .. " 재충전이 끝났을 때 또는 옵션이 켜져 있을 경우 전투를 시작할 때, 기술을 사용할 수 있고 활성화된 주사위 결과가 없거나 1단계 결과가 활성화되어 있거나 %s 효과와 2단계 결과가 함께 활성화되어 있으면 알립니다.",
    COMBAT_ENTRY_ALERT = "전투 시작 시 알림",
    COMBAT_ENTRY_ALERT_TOOLTIP = "전투를 시작할 때도 알림 조건을 확인합니다.",
    COMBAT_ENTRY_DELAY = "전투 시작 알림 지연",
    COMBAT_ENTRY_DELAY_TOOLTIP = "전투 시작 후 설정한 시간(초)만큼 기다립니다. 전투가 끝나면 대기 중인 알림이 취소됩니다.",
    ROLL_THE_BONES_CAST_SOUND = "%s 시전 소리",
    ROLL_THE_BONES_TTS = "주사위를 굴려",

    KEEP_IT_ROLLING = "도박의 연속",
    KEEP_IT_ROLLING_TOOLTIP = "%s의 재충전이 끝났을 때 %s의 3단계 이상 결과가 활성화되어 있으면 알립니다."
        .. " 기술을 사용할 수 있는 상태에서 새로 3단계 이상 결과를 얻어도 알립니다."
        .. " 전투에 돌입할 때 기술을 사용할 수 있고 3단계 이상 결과가 활성화되어 있어도 알립니다.",
    KEEP_IT_ROLLING_TTS = "횡재",
    UNDERMINE = "언더마인",
    UNDERMINE_JACKPOT_SOUND = "%s 횡재 효과음",

    PREPARATION = "마음가짐",
    ADRENALINE_RUSH = "아드레날린 촉진",
    KILLING_SPREE = "광기의 학살자",
    BLADE_RUSH = "질풍 칼날",
    BLADE_FLURRY = "폭풍의 칼날",
    SPELL_READY_TOOLTIP = "%s 기술을 다시 사용할 수 있을 때 알림을 재생합니다.",
    PREPARATION_TOOLTIP = "%s, %s, %s 중 하나를 사용하면 재사용 대기시간을 확인합니다."
        .. " %s 사용이 가능하고 세 기술 모두 재사용 대기 중이면 알립니다.",

    HAVOC_READY_TOOLTIP = "%s|1을;를; 다시 시전할 수 있으면 알립니다. %s|1은;는; 지속 효과 특성입니다.",
    HAVOC_APPLIED_TOOLTIP = "%s|1이;가; 주문 또는 %s|1을;를; 통해 적용되면 알립니다.",
    HAVOC_EXPIRED_TOOLTIP = "%s|1이;가; 주문 또는 %s|1을;를; 통해 적용된 후 종료되면 알립니다.",
    MAYHEM_REFRESH = "%s 갱신 시 알림",
    MAYHEM_REFRESH_TOOLTIP = "%s|1이;가; 활성화된 %s 효과를 갱신하면 적용 알림을 다시 재생합니다.",

    FIERY_BRAND_TOOLTIP = "%s의 피해 감소 강화 효과가 자신에게서 사라지면 알립니다.",

    PET_HEALTH = "소환수 생명력",
    PET_HEALTH_TOOLTIP = "%s 특성이 필요합니다. 소환수의 생명력이 설정한 기준 미만일 때 시각 알림만 표시합니다.",
    PET_HEALTH_THRESHOLD = "생명력 기준",
    PET_HEALTH_SCALE = "크기 비율",
})
