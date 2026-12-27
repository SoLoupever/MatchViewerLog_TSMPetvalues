local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.deDE = {
    SORT_FIRST      = "Wert: 1. Preis",
    SORT_SECOND     = "Wert: 2. Preis",
    SORT_GAP        = "Wert: Differenz (1. - 2.)",
    OPT_LABEL       = "Haustierpreise:",
    OPT_TIP         = "Zwei Preise unter dem Namen jedes Haustiers. Automatisch: dein Realm, dann die Region. Der Prozentwert vergleicht den 1. mit dem 2. Preis: grün, teurer auf deinem Realm; rot, günstiger.",
    OPT_TIP_TSM     = "TradeSkillMaster benötigt seine Desktop-App, um Preise zu liefern. Oribos Exchange bringt eigene mit.",
    MENU_SHOW       = "Preise in der Liste anzeigen",
    MENU_FIRST      = "1. Preis",
    MENU_SECOND     = "2. Preis",
    MENU_ALERT      = "Differenz anzeigen ab",
    ALERT_OFF       = "Nie",
    SRC_AUTO        = "Automatisch",
    SRC_NONE        = "Keiner",
    SRC_OE_MARKET   = "Realm",
    SRC_OE_REGION   = "Region",
    SRC_FORMULA     = "TSM-Formel...",
    FORMULA_PROMPT  = "TradeSkillMaster-Preisformel\n(Beispiel: 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "Ungültige TSM-Formel: %s",
    STATE_ON        = "gefunden",
    STATE_OFF       = "fehlt",
    NO_SOURCE       = "kein Preis-Addon gefunden. Aktiviere TradeSkillMaster oder Oribos Exchange.",
    MVL_TOO_OLD     = "MatchViewerLog 1.4.2 oder neuer wird benötigt.",
}
