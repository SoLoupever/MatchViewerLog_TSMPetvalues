local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.frFR = {
    SORT_FIRST      = "Valeur : 1er prix",
    SORT_SECOND     = "Valeur : 2e prix",
    SORT_GAP        = "Valeur : écart (1er - 2e)",
    OPT_LABEL       = "Prix des mascottes :",
    OPT_TIP         = "Deux prix sous le nom de chaque mascotte. En automatique : ton royaume, puis la région. Le pourcentage compare le 1er prix au 2e : vert, plus cher sur ton royaume ; rouge, moins cher.",
    OPT_TIP_TSM     = "TradeSkillMaster a besoin de son application de bureau pour fournir des prix. Oribos Exchange contient déjà les siens.",
    MENU_SHOW       = "Afficher les prix dans la liste",
    MENU_FIRST      = "1er prix",
    MENU_SECOND     = "2e prix",
    MENU_ALERT      = "Afficher l'écart à partir de",
    ALERT_OFF       = "Jamais",
    SRC_AUTO        = "Automatique",
    SRC_NONE        = "Aucun",
    SRC_OE_MARKET   = "Royaume",
    SRC_OE_REGION   = "Région",
    SRC_FORMULA     = "Formule TSM...",
    FORMULA_PROMPT  = "Formule de prix TradeSkillMaster\n(exemple : 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "Formule TSM invalide : %s",
    STATE_ON        = "détecté",
    STATE_OFF       = "absent",
    NO_SOURCE       = "aucun addon de prix trouvé. Active TradeSkillMaster ou Oribos Exchange.",
    MVL_TOO_OLD     = "MatchViewerLog 1.4.2 ou plus récent est nécessaire.",
}
