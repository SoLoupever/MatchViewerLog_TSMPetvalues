local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.koKR = {
    SORT_FIRST      = "가치: 첫 번째 가격",
    SORT_SECOND     = "가치: 두 번째 가격",
    SORT_GAP        = "가치: 차이 (첫 번째 - 두 번째)",
    OPT_LABEL       = "애완동물 가격:",
    OPT_TIP         = "각 애완동물 이름 아래에 두 가지 가격을 표시합니다. 자동: 내 서버, 그다음 지역. 백분율은 첫 번째 가격을 두 번째 가격과 비교합니다. 초록색은 내 서버가 더 비쌈, 빨간색은 더 저렴함.",
    OPT_TIP_TSM     = "TradeSkillMaster는 데스크톱 앱이 있어야 가격을 제공합니다. Oribos Exchange는 자체 가격을 포함합니다.",
    MENU_SHOW       = "목록에 가격 표시",
    MENU_FIRST      = "첫 번째 가격",
    MENU_SECOND     = "두 번째 가격",
    MENU_ALERT      = "차이 표시 기준",
    ALERT_OFF       = "표시 안 함",
    SRC_AUTO        = "자동",
    SRC_NONE        = "없음",
    SRC_OE_MARKET   = "서버",
    SRC_OE_REGION   = "지역",
    SRC_FORMULA     = "TSM 수식...",
    FORMULA_PROMPT  = "TradeSkillMaster 가격 수식\n(예: 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "잘못된 TSM 수식: %s",
    STATE_ON        = "감지됨",
    STATE_OFF       = "없음",
    NO_SOURCE       = "가격 애드온을 찾을 수 없습니다. TradeSkillMaster 또는 Oribos Exchange를 활성화하세요.",
    MVL_TOO_OLD     = "MatchViewerLog 1.4.2 이상이 필요합니다.",
}
