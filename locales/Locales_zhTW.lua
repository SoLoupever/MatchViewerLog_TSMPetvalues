local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.zhTW = {
    SORT_FIRST      = "價值：第一價格",
    SORT_SECOND     = "價值：第二價格",
    SORT_GAP        = "價值：價差（第一 - 第二）",
    OPT_LABEL       = "寵物價格：",
    OPT_TIP         = "在每個寵物名稱下顯示兩個價格。自動模式：先是你的伺服器，然後是地區。百分比將第一價格與第二價格比較：綠色表示你的伺服器較貴，紅色表示較便宜。",
    OPT_TIP_TSM     = "TradeSkillMaster 需要桌面應用程式才能提供價格。Oribos Exchange 內建價格資料。",
    MENU_SHOW       = "在清單中顯示價格",
    MENU_FIRST      = "第一價格",
    MENU_SECOND     = "第二價格",
    MENU_ALERT      = "顯示價差的下限",
    ALERT_OFF       = "從不",
    SRC_AUTO        = "自動",
    SRC_NONE        = "無",
    SRC_OE_MARKET   = "伺服器",
    SRC_OE_REGION   = "地區",
    SRC_FORMULA     = "TSM 公式...",
    FORMULA_PROMPT  = "TradeSkillMaster 價格公式\n（例如：80%% DBRegionMarketAvg）",
    FORMULA_INVALID = "無效的 TSM 公式：%s",
    STATE_ON        = "已偵測到",
    STATE_OFF       = "缺少",
    NO_SOURCE       = "找不到價格插件。請啟用 TradeSkillMaster 或 Oribos Exchange。",
    MVL_TOO_OLD     = "需要 MatchViewerLog 1.4.2 或更新版本。",
}
