local _, MRR = ...

local L = MRR.L
local CDM_SOUND_SUBTYPE = "Gameplay SFX"
local TEXT_TO_SPEECH = Enum.CooldownViewerSound.TextToSpeech
local JACKPOT_SOUND_KIT_ID = 283499 -- Liberation of Undermine tier set proc
local ROLL_THE_BONES_SOUND_KIT_ID = 58682

MRR.JACKPOT_SOUND = -1
MRR.ROLL_THE_BONES_CAST_SOUND = -2
MRR.ROLL_THE_BONES_TTS = -3
MRR.KEEP_IT_ROLLING_TTS = -4
MRR.GARROTE_TTS = -5
MRR.SPELL_UP_TTS = -6
MRR.SPELL_DOWN_TTS = -7

local SHORT_TTS_PHRASES = {
    [MRR.ROLL_THE_BONES_TTS] = L.ROLL_THE_BONES_TTS,
    [MRR.KEEP_IT_ROLLING_TTS] = L.KEEP_IT_ROLLING_TTS,
}

local SPELL_TTS_SUFFIXES = {
    [MRR.SPELL_UP_TTS] = " UP",
    [MRR.SPELL_DOWN_TTS] = " DOWN",
}

local cdmSoundKits

function MRR.GetCDMSoundKit(sound)
    if not cdmSoundKits and CooldownViewerSoundData then
        -- Blizzard's lookup helpers can initialize a shared cache under addon taint.
        cdmSoundKits = {}
        for _, sounds in ipairs(CooldownViewerSoundData) do
            for _, entry in ipairs(sounds) do
                if entry.soundEnum and entry.text and entry.soundKitID then
                    cdmSoundKits[entry.soundEnum] = entry.soundKitID
                end
            end
        end
    end
    return cdmSoundKits and cdmSoundKits[sound]
end

function MRR.GetReminderSpellName(spellID)
    local name = C_Spell.GetSpellName(spellID)
    if not issecretvalue(name) and name and name ~= "" then
        return name
    end
end

function MRR.GetReminderTTSText(sound, spellID)
    if sound == MRR.GARROTE_TTS then
        return MRR.GetReminderSpellName(MRR.GARROTE_SPELL_ID)
    end
    local phrase = SHORT_TTS_PHRASES[sound]
    if phrase then
        return phrase
    end
    local name = spellID and MRR.GetReminderSpellName(spellID)
    return name and name .. (SPELL_TTS_SUFFIXES[sound] or "")
end

function MRR.SpeakReminderText(text)
    if issecretvalue(text) or type(text) ~= "string" or text == "" then
        return
    end

    -- Use the same voice as CDM without touching Blizzard's chat narration state.
    local voice = TextToSpeech_GetSelectedVoice and TextToSpeech_GetSelectedVoice(Enum.TtsVoiceType.Standard)
    if voice then
        C_VoiceChat.SpeakText(voice.voiceID, text, C_TTSSettings.GetSpeechRate(), C_TTSSettings.GetSpeechVolume(), true)
    end
end

function MRR.PlayReminderSound(sound, spellID, singleCopy)
    local soundKit, volumeOverride
    if sound == MRR.JACKPOT_SOUND then
        soundKit = JACKPOT_SOUND_KIT_ID
    elseif sound == MRR.ROLL_THE_BONES_CAST_SOUND then
        soundKit = ROLL_THE_BONES_SOUND_KIT_ID
        volumeOverride = 1.0 -- The cast kit's base volume is about 0.5.
    elseif sound ~= TEXT_TO_SPEECH and sound ~= MRR.GARROTE_TTS
        and not SHORT_TTS_PHRASES[sound] and not SPELL_TTS_SUFFIXES[sound] then
        soundKit = MRR.GetCDMSoundKit(sound)
    end
    if soundKit then
        local options = {
            soundKitID = soundKit,
            uiSoundSubType = CDM_SOUND_SUBTYPE,
            volumeOverride = volumeOverride,
            forceNoDuplicates = false,
        }
        -- Mix a second instance into the same alert to boost its level on Gameplay SFX.
        if C_Sound.PlaySoundWithOptions(options) and not singleCopy and MRR.settings.duplicateSoundEffects then
            C_Sound.PlaySoundWithOptions(options)
        end
        return
    end

    MRR.SpeakReminderText(MRR.GetReminderTTSText(sound, spellID))
end

function MRR.CanPlayReminder(key)
    local settings = MRR.settings
    return not (settings.forceCombatOnly or settings[key .. "CombatOnly"]) or InCombatLockdown()
end

function MRR.PlayReminderAlert(key, spellID)
    if not MRR.CanPlayReminder(key) then
        return
    end
    MRR.PlayReminderSound(MRR.settings[key .. "Sound"], spellID)
end
