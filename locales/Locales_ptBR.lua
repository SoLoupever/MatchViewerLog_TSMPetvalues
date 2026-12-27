local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.ptBR = {
    SORT_FIRST      = "Valor: 1º preço",
    SORT_SECOND     = "Valor: 2º preço",
    SORT_GAP        = "Valor: diferença (1º - 2º)",
    OPT_LABEL       = "Preços das mascotes:",
    OPT_TIP         = "Dois preços abaixo do nome de cada mascote. No automático: seu reino, depois a região. A porcentagem compara o 1º preço com o 2º: verde, mais caro no seu reino; vermelho, mais barato.",
    OPT_TIP_TSM     = "O TradeSkillMaster precisa do aplicativo de desktop para fornecer preços. O Oribos Exchange já inclui os dele.",
    MENU_SHOW       = "Mostrar preços na lista",
    MENU_FIRST      = "1º preço",
    MENU_SECOND     = "2º preço",
    MENU_ALERT      = "Mostrar a diferença a partir de",
    ALERT_OFF       = "Nunca",
    SRC_AUTO        = "Automático",
    SRC_NONE        = "Nenhum",
    SRC_OE_MARKET   = "Reino",
    SRC_OE_REGION   = "Região",
    SRC_FORMULA     = "Fórmula do TSM...",
    FORMULA_PROMPT  = "Fórmula de preço do TradeSkillMaster\n(exemplo: 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "Fórmula do TSM inválida: %s",
    STATE_ON        = "detectado",
    STATE_OFF       = "ausente",
    NO_SOURCE       = "nenhum addon de preços encontrado. Ative o TradeSkillMaster ou o Oribos Exchange.",
    MVL_TOO_OLD     = "É necessário o MatchViewerLog 1.4.2 ou mais recente.",
}
