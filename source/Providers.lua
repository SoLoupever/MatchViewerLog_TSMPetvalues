local addonName, ns = ...
if not ns.MVL then return end

-- ====================================================
-- PROVIDERS — seul fichier qui parle aux addons de prix, via leurs
-- fonctions publiques (TSM_API, OEMarketInfo). Tout est protege par
-- pcall : une erreur chez eux ne doit pas casser la liste.
-- Une mascotte = { species, level, quality, health, power, speed },
-- sans level si elle n'est pas possedee. Prix en cuivre, ou nil.
-- ====================================================

local P = {}
ns.Providers = P

local function Positive(ok, v)
    if ok and type(v) == "number" and v > 0 then return v end
    return nil
end

-- ---- TradeSkillMaster ----

-- Sources proposees dans le menu (celles que TSM ne connait pas sont masquees).
local TSM_KEYS = {
    "DBMinBuyout", "DBMarket", "DBRecent", "DBHistorical",
    "DBRegionMarketAvg", "DBRegionSaleAvg", "DBRegionHistorical",
}

function P.HasTSM()
    return type(TSM_API) == "table" and type(TSM_API.GetCustomPriceValue) == "function"
end

-- Renvoie true, ou false + message d'erreur de TSM.
function P.ValidateTSM(formula)
    if not P.HasTSM() then return false, "TradeSkillMaster ?" end
    local ok, valid, err = pcall(TSM_API.IsCustomPriceValid, formula)
    if not ok then return false, tostring(valid) end
    return valid and true or false, err
end

function P.TSMKeys()
    local out = {}
    for _, key in ipairs(TSM_KEYS) do
        if P.ValidateTSM(key) then out[#out + 1] = key end
    end
    return out
end

function P.TSM(pet, formula)
    if not P.HasTSM() then return nil end
    local item = "p:" .. pet.species
    if pet.level then item = item .. ":" .. pet.level .. ":" .. pet.quality end
    return Positive(pcall(TSM_API.GetCustomPriceValue, formula, item))
end

-- ---- Oribos Exchange ----

function P.HasOE()
    if type(OEMarketInfo) ~= "function" then return false end
    local ok, loaded = pcall(OEMarketInfo, 0)
    return ok and loaded and true or false
end

-- Les prix d'Oribos Exchange sont ranges par breed, deduit des stats du lien.
-- Mascotte non possedee : breed inconnu. Au niveau 0 tous les breeds ont les
-- memes stats (100/0/0), OE renvoie alors un breed qui a un prix.
local info = {}
function P.OE(pet, field)
    if type(OEMarketInfo) ~= "function" then return nil end
    local link
    if pet.level then
        link = ("battlepet:%d:%d:%d:%d:%d:%d"):format(
            pet.species, pet.level, pet.quality, pet.health, pet.power, pet.speed)
    else
        link = ("battlepet:%d:0:3:100:0:0"):format(pet.species)
    end
    wipe(info)
    local ok = pcall(OEMarketInfo, link, info)
    return Positive(ok, info[field])
end
