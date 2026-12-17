local _, MRR = ...

MRR:RegisterLocale("itIT", {
    TEXT_TO_SPEECH = "Sintesi vocale",
    ALERT_SOUND = "Suono di avviso",
    IN_COMBAT_ONLY = "Solo in combattimento",
    CDM_TRACKING_HINT = "Potrebbe essere necessario monitorare %s nel gestore dei tempi di recupero.",
    FORCE_COMBAT_ONLY = "Forza solo in combattimento",
    FORCE_COMBAT_ONLY_TOOLTIP = "Limita tutti i promemoria al combattimento. Quando è disattivata, vale l’impostazione di ogni promemoria.",
    DUPLICATE_SOUND_EFFECTS = "Raddoppia i suoni senza sintesi vocale",
    DUPLICATE_SOUND_EFFECTS_TOOLTIP = "Riproduce due copie simultanee di ogni effetto sonoro di avviso per aumentarne il volume. La sintesi vocale viene riprodotta una volta per avviso.",
    DECIMAL_SEPARATOR = ",",
    EXPIRATION_LEAD_TIME = "Secondi prima della scadenza",
    EXPIRATION_LEAD_TIME_TOOLTIP = "Imposta quanti secondi prima della scadenza di %s viene riprodotto l'avviso.",

    SHADOW_DANCE = "Danza dell'Ombra",
    SHADOW_BLADES = "Lame d'Ombra",
    SHADOW_DANCE_TOOLTIP = "Riproduce un avviso quando termina l'effetto di %s mentre quello di %s è ancora attivo.",

    IMPROVED_GARROTE = "Garrota Migliorata",
    GARROTE = "Garrota",
    IMPROVED_GARROTE_TOOLTIP = "Riproduce un avviso prima che termini il beneficio di %s."
        .. " Le opzioni di sintesi vocale usano i nomi localizzati di %s (predefinito) e %s.",

    ROLL_THE_BONES = "Roulette Assassina",
    LOADED_DICE = "Giochi Truccati",
    ROLL_THE_BONES_TOOLTIP = "Avvisa prima che il beneficio di %s termini se l'abilità è disponibile."
        .. " Al termine della ricarica o, se l'opzione è attiva, all'ingresso in combattimento, avvisa se l'abilità è disponibile e non hai un risultato attivo, ne hai uno di livello 1 o ne hai uno di livello 2 con %s attivo.",
    COMBAT_ENTRY_ALERT = "Avviso a inizio combattimento",
    COMBAT_ENTRY_ALERT_TOOLTIP = "Verifica anche all'inizio del combattimento se riprodurre il promemoria.",
    COMBAT_ENTRY_DELAY = "Ritardo a inizio combattimento",
    COMBAT_ENTRY_DELAY_TOOLTIP = "Attende questo numero di secondi dopo l'inizio del combattimento. Uscire dal combattimento annulla l'avviso in attesa.",
    ROLL_THE_BONES_CAST_SOUND = "Suono di lancio di %s",
    ROLL_THE_BONES_TTS = "Tira i dadi",

    KEEP_IT_ROLLING = "Roulette Eterna",
    KEEP_IT_ROLLING_TOOLTIP = "Avvisa quando %s termina la ricarica con un risultato di %s di livello 3 o superiore,"
        .. " o quando ottieni un nuovo risultato di livello 3 o superiore con l'abilità disponibile."
        .. " Avvisa anche all'ingresso in combattimento se l'abilità è disponibile e hai un risultato attivo di livello 3 o superiore.",
    KEEP_IT_ROLLING_TTS = "Jackpot",
    UNDERMINE = "Cavafonda",
    UNDERMINE_JACKPOT_SOUND = "Jackpot di %s",

    PREPARATION = "Preparazione",
    ADRENALINE_RUSH = "Scarica d'Adrenalina",
    KILLING_SPREE = "Furia Omicida",
    BLADE_RUSH = "Scatto Tagliente",
    BLADE_FLURRY = "Vortice di Lame",
    SPELL_READY_TOOLTIP = "Riproduce un avviso quando %s è di nuovo disponibile.",
    PREPARATION_TOOLTIP = "Controlla i tempi di recupero dopo l'uso di %s, %s o %s."
        .. " Avvisa se %s è disponibile e tutte e tre le abilità sono in ricarica.",

    HAVOC_READY_TOOLTIP = "Avvisa quando puoi lanciare di nuovo %s. %s è un talento passivo.",
    HAVOC_APPLIED_TOOLTIP = "Avvisa quando %s viene applicato dall'incantesimo o da %s.",
    HAVOC_EXPIRED_TOOLTIP = "Avvisa quando %s termina dopo essere stato applicato dall'incantesimo o da %s.",
    MAYHEM_REFRESH = "Avvisa al rinnovo di %s",
    MAYHEM_REFRESH_TOOLTIP = "Ripete l'avviso di applicazione quando %s rinnova un effetto attivo di %s.",

    FIERY_BRAND_TOOLTIP = "Avvisa quando termina la riduzione dei danni che ricevi da %s.",

    PET_HEALTH = "Salute del famiglio",
    PET_HEALTH_TOOLTIP = "Richiede %s. Mostra un avviso esclusivamente visivo quando la salute del famiglio è sotto la soglia.",
    PET_HEALTH_THRESHOLD = "Soglia di salute",
    PET_HEALTH_SCALE = "Scala",
})
