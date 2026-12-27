local addonName, ns = ...

ns._locales = ns._locales or {}
ns._locales.ruRU = {
    SORT_FIRST      = "Цена: 1-я",
    SORT_SECOND     = "Цена: 2-я",
    SORT_GAP        = "Цена: разница (1-я - 2-я)",
    OPT_LABEL       = "Цены питомцев:",
    OPT_TIP         = "Две цены под именем каждого питомца. Автоматически: ваш игровой мир, затем регион. Процент сравнивает 1-ю цену со 2-й: зелёный - дороже в вашем мире, красный - дешевле.",
    OPT_TIP_TSM     = "TradeSkillMaster получает цены через своё приложение для компьютера. Oribos Exchange уже содержит свои.",
    MENU_SHOW       = "Показывать цены в списке",
    MENU_FIRST      = "1-я цена",
    MENU_SECOND     = "2-я цена",
    MENU_ALERT      = "Показывать разницу от",
    ALERT_OFF       = "Никогда",
    SRC_AUTO        = "Автоматически",
    SRC_NONE        = "Нет",
    SRC_OE_MARKET   = "Игровой мир",
    SRC_OE_REGION   = "Регион",
    SRC_FORMULA     = "Формула TSM...",
    FORMULA_PROMPT  = "Формула цены TradeSkillMaster\n(пример: 80%% DBRegionMarketAvg)",
    FORMULA_INVALID = "Неверная формула TSM: %s",
    STATE_ON        = "найден",
    STATE_OFF       = "нет",
    NO_SOURCE       = "аддон с ценами не найден. Включите TradeSkillMaster или Oribos Exchange.",
    MVL_TOO_OLD     = "Требуется MatchViewerLog 1.4.2 или новее.",
}
