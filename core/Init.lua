local addonName, ns = ...

-- ====================================================
-- INIT (MatchViewerLog_TSMPetvalues) — compagnon de MatchViewerLog :
-- prix des mascottes (TradeSkillMaster / Oribos Exchange) dans la
-- liste. On REUTILISE le bus d'events et les points d'extension de
-- MVL (RegisterPetInfoProvider, RegisterPetSort, RegisterOptionControl).
-- Seuls les reglages sont stockes (MatchViewerLog_TSMPetvaluesDB).
-- ====================================================

-- Traduction (locales chargees avant ce fichier).
local locale   = GetLocale()
local strings  = (ns._locales and (ns._locales[locale] or ns._locales.enUS)) or {}
local fallback = (ns._locales and ns._locales.enUS) or {}
function ns.L(key)
    return strings[key] or fallback[key] or key
end

function ns.Print(msg)
    print("|cff4da6ffMatchViewerLog|r |cffffd200TSMPetvalues|r: " .. msg)
end

-- Liste extensible absente avant MVL 1.4.2 : ns.MVL reste nil et les
-- fichiers suivants ne font rien.
local MVL = _G.MatchViewerLog
if not (MVL and MVL.RegisterPetInfoProvider and MVL.RegisterPetSort) then
    ns.Print(ns.L("MVL_TOO_OLD"))
    return
end
ns.MVL = MVL

-- first / second : "auto", "none", "tsm:<formule>", "oe:market", "oe:region".
-- alert : ecart minimal (%) entre les deux prix pour l'afficher, 0 = jamais.
local DEFAULTS = { show = true, first = "auto", second = "auto", alert = 30 }

function ns.Get(key)
    local v = ns.DB and ns.DB[key]
    if v == nil then return DEFAULTS[key] end
    return v
end

function ns.Set(key, value)
    if DEFAULTS[key] == nil or not ns.DB then return end
    ns.DB[key] = value
    ns.Prices.Reset()
end

-- Base sauvegardee : disponible seulement a ADDON_LOADED.
MVL.RegisterWowEvent("ADDON_LOADED", function(loaded)
    if loaded ~= addonName then return end
    MatchViewerLog_TSMPetvaluesDB = MatchViewerLog_TSMPetvaluesDB or {}
    ns.DB = MatchViewerLog_TSMPetvaluesDB
end)
