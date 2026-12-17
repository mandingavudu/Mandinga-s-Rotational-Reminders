local addonName, MRR = ...

local L = MRR.L
local TEXT_TO_SPEECH = Enum.CooldownViewerSound.TextToSpeech
local TTS_LABEL = COOLDOWN_VIEWER_SETTINGS_ALERT_LABEL_SOUND_TYPE_TEXT_TO_SPEECH or TEXT_TO_SPEECH_LABEL
    or L.TEXT_TO_SPEECH
local SOUND_LABEL = COOLDOWN_VIEWER_SETTINGS_ALERT_TYPE_SOUND or L.ALERT_SOUND
local FORCE_COMBAT_ONLY_VARIABLE = addonName .. "_FORCE_COMBAT_ONLY"
local SOUND_CATEGORY_LABELS = {
    Animals = COOLDOWN_VIEWER_SETTINGS_SOUND_ALERT_CATEGORY_ANIMALS,
    Devices = COOLDOWN_VIEWER_SETTINGS_SOUND_ALERT_CATEGORY_DEVICES,
    Impacts = COOLDOWN_VIEWER_SETTINGS_SOUND_ALERT_CATEGORY_IMPACTS,
    Instruments = COOLDOWN_VIEWER_SETTINGS_SOUND_ALERT_CATEGORY_INSTRUMENTS,
    Short = COOLDOWN_VIEWER_SETTINGS_SOUND_ALERT_CATEGORY_SHORT,
    War2 = COOLDOWN_VIEWER_SETTINGS_SOUND_ALERT_CATEGORY_WAR2,
    War3 = COOLDOWN_VIEWER_SETTINGS_SOUND_ALERT_CATEGORY_WAR3,
}

MandingasRotationalRemindersCheckboxRowMixin = CreateFromMixins(SettingsCheckboxControlMixin)

function MandingasRotationalRemindersCheckboxRowMixin:Init(initializer)
    SettingsCheckboxControlMixin.Init(self, initializer)

    local setting = self.data.combatOnlySetting
    local name = setting:GetName()
    self.CombatOnlyText:SetText(name)
    self.CombatOnlyCheckbox:Init(setting:GetValue(), GenerateClosure(Settings.InitTooltip, name))
    self.cbrHandles:RegisterCallback(self.CombatOnlyCheckbox, SettingsCheckboxMixin.Event.OnValueChanged,
        self.OnCombatOnlyCheckboxChanged, self)
    self.cbrHandles:SetOnValueChangedCallback(setting:GetVariable(), self.OnCombatOnlySettingChanged, self)
    self.cbrHandles:SetOnValueChangedCallback(FORCE_COMBAT_ONLY_VARIABLE, self.EvaluateState, self)
end

function MandingasRotationalRemindersCheckboxRowMixin:EvaluateState()
    SettingsCheckboxControlMixin.EvaluateState(self)
    local enabled = self.Checkbox:IsEnabled() and not MRR.settings.forceCombatOnly
    self.CombatOnlyCheckbox:SetEnabled(enabled)
    local color = enabled and NORMAL_FONT_COLOR or GRAY_FONT_COLOR
    self.CombatOnlyText:SetTextColor(color:GetRGB())
end

function MandingasRotationalRemindersCheckboxRowMixin:OnCombatOnlyCheckboxChanged(value)
    self.data.combatOnlySetting:SetValue(value)
    PlaySound(value and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF)
end

function MandingasRotationalRemindersCheckboxRowMixin:OnCombatOnlySettingChanged(_, value)
    self.CombatOnlyCheckbox:SetValue(value)
end

function MandingasRotationalRemindersCheckboxRowMixin:Release()
    self.CombatOnlyCheckbox:Release()
    SettingsCheckboxControlMixin.Release(self)
end

MandingasRotationalRemindersTrackingHintMixin = {}

function MandingasRotationalRemindersTrackingHintMixin:Init(initializer)
    self.Text:SetText(initializer:GetData().text)
end

local function FormatSpellList(names)
    local count = #names
    if count == 1 then
        return names[1]
    end
    return table.concat(names, ", ", 1, count - 1) .. " & " .. names[count]
end

local function RegisterTrackingHint(layout, trackedBuffs)
    local initializer = Settings.CreateElementInitializer("MandingasRotationalRemindersTrackingHintTemplate", {})
    initializer:AddShownPredicate(function()
        local names = {}
        for _, buff in ipairs(trackedBuffs) do
            local mayNeedTracking = false
            for _, auraID in ipairs(buff.auraIDs) do
                local secrecy = C_Secrets.GetSpellAuraSecrecy(auraID)
                if secrecy == Enum.SecrecyLevel.AlwaysSecret or secrecy == Enum.SecrecyLevel.ContextuallySecret then
                    mayNeedTracking = true
                end
            end
            if mayNeedTracking then
                for _, name in ipairs(buff.names) do
                    names[#names + 1] = HIGHLIGHT_FONT_COLOR:WrapTextInColorCode(name)
                end
            end
        end
        initializer:GetData().text = #names > 0 and L.CDM_TRACKING_HINT:format(FormatSpellList(names)) or nil
        return #names > 0
    end)
    layout:AddInitializer(initializer)
end

local function GetSettingsSpellName(spellID, fallbackName)
    return MRR.GetReminderSpellName(spellID) or fallbackName
end

local function CreateSecondsSliderOptions(minimum, maximum)
    local options = Settings.CreateSliderOptions(minimum, maximum, 0.1)
    local DECIMAL_SEPARATOR = DECIMAL_SEPERATOR or L.DECIMAL_SEPARATOR
    options:SetLabelFormatter(MinimalSliderWithSteppersMixin.Label.Right, function(value)
        return (("%.1f s"):format(value):gsub("[.,]", DECIMAL_SEPARATOR))
    end)
    return options
end

local function RegisterLeadTime(category, reminder, variable, enabledControl, enabledSetting)
    local MIN_LEAD_TIME, MAX_LEAD_TIME = 0.5, 5
    local settings = MRR.settings
    local key = reminder.key .. "LeadTime"
    local lead = settings[key]
    if type(lead) ~= "number" or not (lead >= MIN_LEAD_TIME and lead <= MAX_LEAD_TIME) then
        settings[key] = reminder.defaultLeadTime
    end

    local setting = Settings.RegisterAddOnSetting(category, variable .. "_LEAD_TIME",
        key, settings, Settings.VarType.Number, L.EXPIRATION_LEAD_TIME, reminder.defaultLeadTime)
    local options = CreateSecondsSliderOptions(MIN_LEAD_TIME, MAX_LEAD_TIME)
    local tooltip = L.EXPIRATION_LEAD_TIME_TOOLTIP:format(reminder.spellName)
    local control = Settings.CreateSlider(category, setting, options, tooltip)
    control:Indent()
    control:SetParentInitializer(enabledControl, function()
        return enabledSetting:GetValue()
    end)
end

local function RegisterReminder(category, layout, reminder)
    local settings = MRR.settings
    local enabledKey = reminder.key .. "Enabled"
    local combatOnlyKey = reminder.key .. "CombatOnly"
    local variable = addonName .. "_" .. reminder.variable
    if type(settings[enabledKey]) ~= "boolean" then
        settings[enabledKey] = true
    end
    if type(settings[combatOnlyKey]) ~= "boolean" then
        settings[combatOnlyKey] = false
    end
    local spellName = reminder.spellName
    local enabledSetting = Settings.RegisterAddOnSetting(category, variable .. "_ENABLED",
        enabledKey, settings, Settings.VarType.Boolean, reminder.name or spellName, true)
    local combatOnlySetting = Settings.RegisterAddOnSetting(category, variable .. "_COMBAT_ONLY",
        combatOnlyKey, settings, Settings.VarType.Boolean, L.IN_COMBAT_ONLY, false)
    if reminder.onCombatOnlyChanged then
        combatOnlySetting:SetValueChangedCallback(reminder.onCombatOnlyChanged)
    end
    local enabledControl = Settings.CreateControlInitializer("MandingasRotationalRemindersCheckboxRowTemplate",
        enabledSetting, nil, reminder.tooltip)
    enabledControl:GetData().combatOnlySetting = combatOnlySetting
    enabledControl:AddSearchTags(L.IN_COMBAT_ONLY)
    layout:AddInitializer(enabledControl)
    enabledSetting:SetValueChangedCallback(reminder.refreshTracking)
    if reminder.trackedBuffs then
        RegisterTrackingHint(layout, reminder.trackedBuffs)
    end
    if reminder.visualOnly then
        return enabledControl, enabledSetting
    end

    local soundKey = reminder.key .. "Sound"
    if type(settings[soundKey]) ~= "number" then
        settings[soundKey] = TEXT_TO_SPEECH
    end
    local customSound = reminder.customSound
    local alternateTTSSound = reminder.alternateTTSSound
    local fullTTSLabel = alternateTTSSound and ("%s (%s)"):format(TTS_LABEL, spellName) or TTS_LABEL
    local soundSetting = Settings.RegisterAddOnSetting(category, variable .. "_SOUND",
        soundKey, settings, Settings.VarType.Number, SOUND_LABEL, TEXT_TO_SPEECH)
    local soundControl = Settings.CreateDropdown(category, soundSetting, function()
        return {}
    end)
    soundControl:Indent()
    soundControl:SetParentInitializer(enabledControl, function()
        return enabledSetting:GetValue()
    end)

    local function IsSelected(sound)
        local selected = soundSetting:GetValue()
        if selected == TEXT_TO_SPEECH or (customSound and selected == customSound)
            or (alternateTTSSound and selected == alternateTTSSound)
            or MRR.GetCDMSoundKit(selected) then
            return selected == sound
        end
        return sound == TEXT_TO_SPEECH
    end

    local function SetSelected(sound)
        soundSetting:SetValue(sound)
    end

    soundControl.customOptionHandler = function(rootDescription)
        local function AddSoundWithPreview(description, label, sound, previewText, singleCopy)
            local radio = description:CreateRadio(label, IsSelected, SetSelected, sound)
            if CooldownViewerAlert_SetupTypeButton then
                radio:AddInitializer(function(button)
                    local preview = MenuTemplates.AttachUtilityButton(button)
                    preview.Texture:Hide()
                    CooldownViewerAlert_SetupTypeButton(preview, Enum.CooldownViewerAlertType.Sound)
                    MenuTemplates.SetUtilityButtonAnchor(preview, MenuVariants.GearButtonAnchor, button, 0, 0)
                    MenuTemplates.SetUtilityButtonTooltipText(preview, COOLDOWN_VIEWER_SETTINGS_ALERT_MENU_PLAY_SAMPLE)
                    MenuTemplates.SetUtilityButtonClickHandler(preview, function()
                        if previewText then
                            MRR.SpeakReminderText(previewText)
                        else
                            MRR.PlayReminderSound(sound, reminder.spellID, singleCopy)
                        end
                    end)
                    if button.Layout then
                        button:Layout()
                    end
                end)
            end
        end

        AddSoundWithPreview(rootDescription, fullTTSLabel, TEXT_TO_SPEECH, spellName)
        local alternateText = alternateTTSSound and MRR.GetReminderTTSText(alternateTTSSound, reminder.spellID)
        if alternateText then
            AddSoundWithPreview(rootDescription, ("%s (%s)"):format(TTS_LABEL, alternateText), alternateTTSSound,
                alternateText)
        end
        if customSound then
            AddSoundWithPreview(rootDescription, reminder.customSoundLabel, customSound)
        end
        if not CooldownViewerSoundData then
            return
        end
        local categoryLabels = {}
        for name, categoryID in pairs(Enum.CooldownViewerSoundCategory) do
            categoryLabels[categoryID] = SOUND_CATEGORY_LABELS[name]
        end
        for categoryID, sounds in ipairs(CooldownViewerSoundData) do
            local label = categoryLabels[categoryID]
            if label then
                local category = rootDescription:CreateButton(label, nop)
                for _, entry in ipairs(sounds) do
                    if entry.soundEnum and entry.text then
                        AddSoundWithPreview(category, entry.text, entry.soundEnum, nil, true)
                    end
                end
            end
        end
    end
    if reminder.defaultLeadTime then
        RegisterLeadTime(category, reminder, variable, enabledControl, enabledSetting)
    end
    return enabledControl, enabledSetting
end

local function RegisterCombatEntryDelay(category, key, variable, parentControl, parentSetting, requiredSetting)
    local MAX_COMBAT_ENTRY_DELAY = 5
    local settings = MRR.settings
    local delayKey = key .. "CombatEntryDelay"
    local delay = settings[delayKey]
    if type(delay) ~= "number" or not (delay >= 0 and delay <= MAX_COMBAT_ENTRY_DELAY) then
        settings[delayKey] = 0
    end

    local delaySetting = Settings.RegisterAddOnSetting(category, addonName .. "_" .. variable .. "_COMBAT_ENTRY_DELAY",
        delayKey, settings, Settings.VarType.Number, L.COMBAT_ENTRY_DELAY, 0)
    local delayControl = Settings.CreateSlider(category, delaySetting,
        CreateSecondsSliderOptions(0, MAX_COMBAT_ENTRY_DELAY), L.COMBAT_ENTRY_DELAY_TOOLTIP)
    delayControl:Indent()
    delayControl:SetParentInitializer(parentControl, function()
        return parentSetting:GetValue() and (not requiredSetting or requiredSetting:GetValue())
    end)
    if requiredSetting then
        delayControl:AddEvaluateStateCVar(requiredSetting:GetVariable())
    end
end

local function RegisterRollTheBonesCombatEntry(category, reminderControl, reminderSetting)
    local settings = MRR.settings
    if type(settings.rollTheBonesCombatEntryEnabled) ~= "boolean" then
        settings.rollTheBonesCombatEntryEnabled = true
    end

    local entrySetting = Settings.RegisterAddOnSetting(category, addonName .. "_ROLL_THE_BONES_COMBAT_ENTRY_ENABLED",
        "rollTheBonesCombatEntryEnabled", settings, Settings.VarType.Boolean, L.COMBAT_ENTRY_ALERT, true)
    local entryControl = Settings.CreateCheckbox(category, entrySetting, L.COMBAT_ENTRY_ALERT_TOOLTIP)
    entryControl:Indent()
    entryControl:SetParentInitializer(reminderControl, function()
        return reminderSetting:GetValue()
    end)

    RegisterCombatEntryDelay(category, "rollTheBones", "ROLL_THE_BONES", entryControl, entrySetting, reminderSetting)
end

local function RegisterSubtletyReminders(category, layout)
    local shadowDanceName = GetSettingsSpellName(MRR.SHADOW_DANCE_SPELL_ID, L.SHADOW_DANCE)
    local shadowBladesName = GetSettingsSpellName(MRR.SHADOW_BLADES_SPELL_ID, L.SHADOW_BLADES)
    RegisterReminder(category, layout, {
        key = "shadowDance",
        variable = "SHADOW_DANCE",
        spellID = MRR.SHADOW_DANCE_SPELL_ID,
        spellName = shadowDanceName,
        tooltip = L.SHADOW_DANCE_TOOLTIP:format(shadowDanceName, shadowBladesName),
        trackedBuffs = {
            {
                -- The Shadow Dance fallback reads both buffs from the viewer together.
                names = { shadowDanceName, shadowBladesName },
                auraIDs = { MRR.SHADOW_DANCE_AURA_SPELL_ID, MRR.SHADOW_DANCE_SPELL_ID, MRR.SHADOW_BLADES_SPELL_ID },
            },
        },
        refreshTracking = MRR.RefreshShadowDanceTracking,
    })
end

local function RegisterAssassinationReminders(category, layout)
    local improvedGarroteName = GetSettingsSpellName(MRR.IMPROVED_GARROTE_SPELL_ID, L.IMPROVED_GARROTE)
    local garroteName = GetSettingsSpellName(MRR.GARROTE_SPELL_ID, L.GARROTE)
    RegisterReminder(category, layout, {
        key = "improvedGarrote",
        variable = "IMPROVED_GARROTE",
        spellID = MRR.IMPROVED_GARROTE_SPELL_ID,
        alternateTTSSound = MRR.GARROTE_TTS,
        spellName = improvedGarroteName,
        tooltip = L.IMPROVED_GARROTE_TOOLTIP:format(improvedGarroteName, improvedGarroteName, garroteName),
        defaultLeadTime = 1.5,
        refreshTracking = MRR.RefreshImprovedGarroteTracking,
    })
end

local function RegisterOutlawReminders(category, layout)
    local rollTheBonesName = GetSettingsSpellName(MRR.ROLL_THE_BONES_SPELL_ID, L.ROLL_THE_BONES)
    local loadedDiceName = GetSettingsSpellName(MRR.LOADED_DICE_SPELL_ID, L.LOADED_DICE)
    local rollTheBonesTracker = { names = { rollTheBonesName }, auraIDs = MRR.ROLL_THE_BONES_AURA_SPELL_IDS }
    local rollControl, rollSetting = RegisterReminder(category, layout, {
        key = "rollTheBones",
        variable = "ROLL_THE_BONES",
        spellID = MRR.ROLL_THE_BONES_SPELL_ID,
        spellName = rollTheBonesName,
        customSound = MRR.ROLL_THE_BONES_CAST_SOUND,
        customSoundLabel = L.ROLL_THE_BONES_CAST_SOUND:format(rollTheBonesName),
        alternateTTSSound = MRR.ROLL_THE_BONES_TTS,
        tooltip = L.ROLL_THE_BONES_TOOLTIP:format(rollTheBonesName, loadedDiceName),
        trackedBuffs = {
            rollTheBonesTracker,
            { names = { loadedDiceName }, auraIDs = { MRR.LOADED_DICE_SPELL_ID } },
        },
        defaultLeadTime = 2,
        refreshTracking = MRR.RefreshCooldownReminderTracking,
    })
    RegisterRollTheBonesCombatEntry(category, rollControl, rollSetting)
    local keepItRollingName = GetSettingsSpellName(MRR.KEEP_IT_ROLLING_SPELL_ID, L.KEEP_IT_ROLLING)
    local undermine = C_Map.GetMapInfo(2346)
    local undermineName = undermine and undermine.name or L.UNDERMINE
    local keepControl, keepSetting = RegisterReminder(category, layout, {
        key = "keepItRolling",
        variable = "KEEP_IT_ROLLING",
        spellID = MRR.KEEP_IT_ROLLING_SPELL_ID,
        spellName = keepItRollingName,
        customSound = MRR.JACKPOT_SOUND,
        customSoundLabel = L.UNDERMINE_JACKPOT_SOUND:format(undermineName),
        alternateTTSSound = MRR.KEEP_IT_ROLLING_TTS,
        tooltip = L.KEEP_IT_ROLLING_TOOLTIP:format(keepItRollingName, rollTheBonesName),
        trackedBuffs = { rollTheBonesTracker },
        refreshTracking = MRR.RefreshCooldownReminderTracking,
    })
    RegisterCombatEntryDelay(category, "keepItRolling", "KEEP_IT_ROLLING", keepControl, keepSetting)
    local preparationName = GetSettingsSpellName(MRR.PREPARATION_SPELL_ID, L.PREPARATION)
    local PREPARATION_COOLDOWN_SPELL_IDS = MRR.PREPARATION_COOLDOWN_SPELL_IDS
    RegisterReminder(category, layout, {
        key = "preparation",
        variable = "PREPARATION",
        spellID = MRR.PREPARATION_SPELL_ID,
        spellName = preparationName,
        tooltip = L.PREPARATION_TOOLTIP:format(
            GetSettingsSpellName(PREPARATION_COOLDOWN_SPELL_IDS[1], L.ADRENALINE_RUSH),
            GetSettingsSpellName(PREPARATION_COOLDOWN_SPELL_IDS[2], L.KILLING_SPREE),
            GetSettingsSpellName(PREPARATION_COOLDOWN_SPELL_IDS[3], L.BLADE_RUSH),
            preparationName),
        refreshTracking = MRR.RefreshCooldownReminderTracking,
    })

    for _, reminder in ipairs(MRR.OUTLAW_READY_REMINDERS) do
        local spellName = GetSettingsSpellName(reminder.spellID, L[reminder.variable])
        RegisterReminder(category, layout, {
            key = reminder.key,
            variable = reminder.variable,
            spellID = reminder.spellID,
            spellName = spellName,
            tooltip = L.SPELL_READY_TOOLTIP:format(spellName),
            refreshTracking = MRR.RefreshCooldownReminderTracking,
        })
    end
end

local function RegisterDestructionReminders(category, layout)
    local havoc = GetSettingsSpellName(MRR.HAVOC_SPELL_ID, L.HAVOC)
    local mayhem = GetSettingsSpellName(MRR.MAYHEM_SPELL_ID, L.MAYHEM)
    RegisterReminder(category, layout, {
        key = "havocReady",
        variable = "HAVOC_READY",
        spellID = MRR.HAVOC_SPELL_ID,
        spellName = havoc,
        name = ("%s (%s)"):format(havoc, COOLDOWN_VIEWER_SETTINGS_ALERT_WHEN_AVAILABLE),
        tooltip = L.HAVOC_READY_TOOLTIP:format(havoc, mayhem),
        refreshTracking = MRR.RefreshCooldownReminderTracking,
    })
    local appliedControl, appliedSetting = RegisterReminder(category, layout, {
        key = "havocApplied",
        variable = "HAVOC_APPLIED",
        spellID = MRR.HAVOC_SPELL_ID,
        spellName = havoc,
        alternateTTSSound = MRR.SPELL_UP_TTS,
        name = ("%s (%s)"):format(havoc, COOLDOWN_VIEWER_SETTINGS_ALERT_WHEN_AURA_APPLIED),
        tooltip = L.HAVOC_APPLIED_TOOLTIP:format(havoc, mayhem),
        refreshTracking = MRR.RefreshHavocTracking,
    })
    local settings = MRR.settings
    if type(settings.mayhemRefreshEnabled) ~= "boolean" then
        settings.mayhemRefreshEnabled = false
    end
    local refreshSetting = Settings.RegisterAddOnSetting(category, addonName .. "_MAYHEM_REFRESH_ENABLED",
        "mayhemRefreshEnabled", settings, Settings.VarType.Boolean, L.MAYHEM_REFRESH:format(mayhem), false)
    local refreshControl = Settings.CreateCheckbox(category, refreshSetting, L.MAYHEM_REFRESH_TOOLTIP:format(mayhem, havoc))
    refreshControl:Indent()
    refreshControl:SetParentInitializer(appliedControl, function()
        return appliedSetting:GetValue()
    end)

    RegisterReminder(category, layout, {
        key = "havocExpired",
        variable = "HAVOC_EXPIRED",
        spellID = MRR.HAVOC_SPELL_ID,
        spellName = havoc,
        alternateTTSSound = MRR.SPELL_DOWN_TTS,
        name = ("%s (%s)"):format(havoc, COOLDOWN_VIEWER_SETTINGS_ALERT_WHEN_AURA_REMOVED),
        tooltip = L.HAVOC_EXPIRED_TOOLTIP:format(havoc, mayhem),
        refreshTracking = MRR.RefreshHavocTracking,
    })
    RegisterTrackingHint(layout, {
        { names = { havoc }, auraIDs = { MRR.HAVOC_SPELL_ID } },
        { names = { mayhem }, auraIDs = { MRR.MAYHEM_AURA_SPELL_ID } },
    })
end

local function RegisterVengeanceReminders(category, layout)
    local spellName = GetSettingsSpellName(MRR.FIERY_BRAND_SPELL_ID, L.FIERY_BRAND)
    RegisterReminder(category, layout, {
        key = "fieryBrand",
        variable = "FIERY_BRAND",
        spellID = MRR.FIERY_BRAND_SPELL_ID,
        spellName = spellName,
        tooltip = L.FIERY_BRAND_TOOLTIP:format(spellName),
        trackedBuffs = { { names = { spellName }, auraIDs = MRR.FIERY_BRAND_AURA_SPELL_IDS } },
        refreshTracking = MRR.RefreshCooldownReminderTracking,
    })
end

local function RegisterPetHealthOptions(category, layout)
    local MIN_THRESHOLD, MAX_THRESHOLD = 1, 99
    local MIN_SCALE, MAX_SCALE = 50, 300
    local settings = MRR.settings
    local threshold = settings.petHealthThreshold
    if type(threshold) ~= "number" or not (threshold >= MIN_THRESHOLD and threshold <= MAX_THRESHOLD) then
        settings.petHealthThreshold = MRR.DEFAULT_PET_HEALTH_THRESHOLD
    end
    local scale = settings.petHealthScale
    if type(scale) ~= "number" or not (scale >= MIN_SCALE and scale <= MAX_SCALE) then
        settings.petHealthScale = MRR.DEFAULT_PET_HEALTH_SCALE
    end

    local talentName = GetSettingsSpellName(MRR.INFERNAL_BENEFICIARY_SPELL_ID, L.INFERNAL_BENEFICIARY)
    local tooltip = L.PET_HEALTH_TOOLTIP:format(talentName)
    layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(PET or L.PET_HEALTH))
    local reminderControl, reminderSetting = RegisterReminder(category, layout, {
        key = "petHealth",
        variable = "PET_HEALTH",
        name = L.PET_HEALTH,
        tooltip = tooltip,
        visualOnly = true,
        onCombatOnlyChanged = MRR.CheckPetHealth,
        refreshTracking = MRR.RefreshPetHealthTracking,
    })

    local function IsReminderEnabled()
        return reminderSetting:GetValue()
    end

    local function RegisterPercentageSlider(key, variableSuffix, label, minimum, maximum, default, onChanged)
        local setting = Settings.RegisterAddOnSetting(category, addonName .. variableSuffix, key, settings,
            Settings.VarType.Number, label, default)
        setting:SetValueChangedCallback(onChanged)
        local options = Settings.CreateSliderOptions(minimum, maximum, 1)
        options:SetLabelFormatter(MinimalSliderWithSteppersMixin.Label.Right, function(value)
            return FormatPercentage(value / 100, true)
        end)
        local control = Settings.CreateSlider(category, setting, options, tooltip)
        control:Indent()
        control:SetParentInitializer(reminderControl, IsReminderEnabled)
    end

    RegisterPercentageSlider("petHealthThreshold", "_PET_HEALTH_THRESHOLD", L.PET_HEALTH_THRESHOLD,
        MIN_THRESHOLD, MAX_THRESHOLD, MRR.DEFAULT_PET_HEALTH_THRESHOLD, MRR.CheckPetHealth)
    RegisterPercentageSlider("petHealthScale", "_PET_HEALTH_SCALE", L.PET_HEALTH_SCALE,
        MIN_SCALE, MAX_SCALE, MRR.DEFAULT_PET_HEALTH_SCALE, MRR.ApplyPetHealthScale)
    MRR.RefreshPetHealthTracking()
end

local function CompareOptionNames(left, right)
    return strcmputf8i(left.name, right.name) < 0
end

local function RegisterClassOptions(parentCategory, page)
    local category, layout = Settings.RegisterVerticalLayoutSubcategory(parentCategory, page.name)
    if page.registerClassReminders then
        page.registerClassReminders(category, layout)
    end
    for _, specialization in ipairs(page.specializations) do
        local _, name = GetSpecializationInfoForSpecID(specialization.id)
        specialization.name = name
    end
    table.sort(page.specializations, CompareOptionNames)
    for _, specialization in ipairs(page.specializations) do
        layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(specialization.name))
        specialization.register(category, layout)
    end
    Settings.RegisterAddOnCategory(category)
end

local function RegisterOptions()
    if type(MandingasRotationalRemindersDB) ~= "table" then
        MandingasRotationalRemindersDB = {}
    end
    MRR.settings = MandingasRotationalRemindersDB

    local title = C_AddOns.GetAddOnMetadata(addonName, "Title") or addonName
    local category, layout = Settings.RegisterVerticalLayoutCategory(title)
    local settings = MRR.settings
    if type(settings.forceCombatOnly) ~= "boolean" then
        settings.forceCombatOnly = false
    end
    local combatOnlySetting = Settings.RegisterAddOnSetting(category, FORCE_COMBAT_ONLY_VARIABLE,
        "forceCombatOnly", settings, Settings.VarType.Boolean, L.FORCE_COMBAT_ONLY, false)
    combatOnlySetting:SetValueChangedCallback(MRR.CheckPetHealth)
    Settings.CreateCheckbox(category, combatOnlySetting, L.FORCE_COMBAT_ONLY_TOOLTIP)

    layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(AUDIO_LABEL))
    if type(settings.duplicateSoundEffects) ~= "boolean" then
        settings.duplicateSoundEffects = true
    end
    local duplicateSetting = Settings.RegisterAddOnSetting(category, addonName .. "_DUPLICATE_SOUND_EFFECTS",
        "duplicateSoundEffects", settings, Settings.VarType.Boolean, L.DUPLICATE_SOUND_EFFECTS, true)
    Settings.CreateCheckbox(category, duplicateSetting, L.DUPLICATE_SOUND_EFFECTS_TOOLTIP)

    Settings.RegisterAddOnCategory(category)

    local classPages = {
        {
            name = LOCALIZED_CLASS_NAMES_MALE.ROGUE,
            specializations = {
                { id = 259, register = RegisterAssassinationReminders },
                { id = 260, register = RegisterOutlawReminders },
                { id = 261, register = RegisterSubtletyReminders },
            },
        },
        {
            name = LOCALIZED_CLASS_NAMES_MALE.WARLOCK,
            registerClassReminders = RegisterPetHealthOptions,
            specializations = { { id = 267, register = RegisterDestructionReminders } },
        },
        {
            name = LOCALIZED_CLASS_NAMES_MALE.DEMONHUNTER,
            specializations = { { id = 581, register = RegisterVengeanceReminders } },
        },
    }
    table.sort(classPages, CompareOptionNames)
    for _, page in ipairs(classPages) do
        RegisterClassOptions(category, page)
    end

    SLASH_MANDINGASROTATIONALREMINDERS1 = "/mrr"
    SlashCmdList.MANDINGASROTATIONALREMINDERS = function()
        Settings.OpenToCategory(category:GetID())
    end
end

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent", function(self, _, loadedAddon)
    if loadedAddon == addonName then
        self:UnregisterEvent("ADDON_LOADED")
        RegisterOptions()
    end
end)
