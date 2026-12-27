local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.esMX = {
    SORT_FIRST      = "Valor: 1.er precio",
    SORT_SECOND     = "Valor: 2.º precio",
    SORT_GAP        = "Valor: diferencia (1.º - 2.º)",
    OPT_LABEL       = "Precios de mascotas:",
    OPT_TIP         = "Dos precios bajo el nombre de cada mascota. En automático: tu reino y luego la región. El porcentaje compara el 1.er precio con el 2.º: verde, más caro en tu reino; rojo, más barato.",
    OPT_TIP_TSM     = "TradeSkillMaster necesita su aplicación de escritorio para dar precios. Oribos Exchange ya incluye los suyos.",
    MENU_SHOW       = "Mostrar precios en la lista",
    MENU_FIRST      = "1.er precio",
    MENU_SECOND     = "2.º precio",
    MENU_ALERT      = "Mostrar la diferencia desde",
    ALERT_OFF       = "Nunca",
    SRC_AUTO        = "Automático",
    SRC_NONE        = "Ninguno",
    SRC_OE_MARKET   = "Reino",
    SRC_OE_REGION   = "Región",
    SRC_FORMULA     = "Fórmula de TSM...",
    FORMULA_PROMPT  = "Fórmula de precio de TradeSkillMaster\n(ejemplo: 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "Fórmula de TSM no válida: %s",
    STATE_ON        = "detectado",
    STATE_OFF       = "ausente",
    NO_SOURCE       = "no se encontró ningún addon de precios. Activa TradeSkillMaster u Oribos Exchange.",
    MVL_TOO_OLD     = "Se necesita MatchViewerLog 1.4.2 o posterior.",
}
