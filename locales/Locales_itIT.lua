local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.itIT = {
    SORT_FIRST      = "Valore: 1° prezzo",
    SORT_SECOND     = "Valore: 2° prezzo",
    SORT_GAP        = "Valore: differenza (1° - 2°)",
    OPT_LABEL       = "Prezzi delle mascotte:",
    OPT_TIP         = "Due prezzi sotto il nome di ogni mascotte. In automatico: il tuo reame, poi la regione. La percentuale confronta il 1° prezzo con il 2°: verde, più caro sul tuo reame; rosso, meno caro.",
    OPT_TIP_TSM     = "TradeSkillMaster ha bisogno della sua app desktop per fornire i prezzi. Oribos Exchange include già i suoi.",
    MENU_SHOW       = "Mostra i prezzi nell'elenco",
    MENU_FIRST      = "1° prezzo",
    MENU_SECOND     = "2° prezzo",
    MENU_ALERT      = "Mostra la differenza da",
    ALERT_OFF       = "Mai",
    SRC_AUTO        = "Automatico",
    SRC_NONE        = "Nessuno",
    SRC_OE_MARKET   = "Reame",
    SRC_OE_REGION   = "Regione",
    SRC_FORMULA     = "Formula TSM...",
    FORMULA_PROMPT  = "Formula di prezzo TradeSkillMaster\n(esempio: 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "Formula TSM non valida: %s",
    STATE_ON        = "rilevato",
    STATE_OFF       = "assente",
    NO_SOURCE       = "nessun addon di prezzi trovato. Attiva TradeSkillMaster o Oribos Exchange.",
    MVL_TOO_OLD     = "È necessario MatchViewerLog 1.4.2 o successivo.",
}
