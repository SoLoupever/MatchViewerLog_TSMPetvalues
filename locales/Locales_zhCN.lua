local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.zhCN = {
    SORT_FIRST      = "价值：第一价格",
    SORT_SECOND     = "价值：第二价格",
    SORT_GAP        = "价值：差价（第一 - 第二）",
    OPT_LABEL       = "宠物价格：",
    OPT_TIP         = "在每个宠物名称下显示两个价格。自动模式：先是你的服务器，然后是地区。百分比将第一价格与第二价格比较：绿色表示你的服务器更贵，红色表示更便宜。",
    OPT_TIP_TSM     = "TradeSkillMaster 需要桌面应用程序才能提供价格。Oribos Exchange 自带价格数据。",
    MENU_SHOW       = "在列表中显示价格",
    MENU_FIRST      = "第一价格",
    MENU_SECOND     = "第二价格",
    MENU_ALERT      = "显示差价的下限",
    ALERT_OFF       = "从不",
    SRC_AUTO        = "自动",
    SRC_NONE        = "无",
    SRC_OE_MARKET   = "服务器",
    SRC_OE_REGION   = "地区",
    SRC_FORMULA     = "TSM 公式...",
    FORMULA_PROMPT  = "TradeSkillMaster 价格公式\n（例如：80%% DBRegionMarketAvg）",
    FORMULA_INVALID = "无效的 TSM 公式：%s",
    STATE_ON        = "已检测到",
    STATE_OFF       = "缺失",
    NO_SOURCE       = "未找到价格插件。请启用 TradeSkillMaster 或 Oribos Exchange。",
    MVL_TOO_OLD     = "需要 MatchViewerLog 1.4.2 或更高版本。",
}
