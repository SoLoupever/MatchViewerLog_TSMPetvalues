local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.enUS = {
    SORT_FIRST      = "Value: 1st price",
    SORT_SECOND     = "Value: 2nd price",
    SORT_GAP        = "Value: gap (1st - 2nd)",
    OPT_LABEL       = "Pet prices:",
    OPT_TIP         = "Two prices under each pet's name. On automatic: your realm, then the region. The percentage compares the 1st price with the 2nd: green, more expensive on your realm; red, cheaper.",
    OPT_TIP_TSM     = "TradeSkillMaster needs its desktop app to supply prices. Oribos Exchange ships with its own.",
    MENU_SHOW       = "Show prices in the list",
    MENU_FIRST      = "1st price",
    MENU_SECOND     = "2nd price",
    MENU_ALERT      = "Show the gap from",
    ALERT_OFF       = "Never",
    SRC_AUTO        = "Automatic",
    SRC_NONE        = "None",
    SRC_OE_MARKET   = "Realm",
    SRC_OE_REGION   = "Region",
    SRC_FORMULA     = "TSM formula...",
    FORMULA_PROMPT  = "TradeSkillMaster price formula\n(example: 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "Invalid TSM formula: %s",
    STATE_ON        = "found",
    STATE_OFF       = "missing",
    NO_SOURCE       = "no price addon found. Enable TradeSkillMaster or Oribos Exchange.",
    MVL_TOO_OLD     = "MatchViewerLog 1.4.2 or later is required.",
}
