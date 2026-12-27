local addonName, ns = ...
if not ns.MVL then return end

-- ====================================================
-- PRICES — les deux prix d'une mascotte selon les reglages, avec
-- cache : le tri interroge toute la collection d'un coup. Le cache est
-- vide a la fermeture de la fenetre et a chaque changement de reglage.
-- ====================================================

local Prices = {}
ns.Prices = Prices

local P = ns.Providers
local cache = {}

local function Describe(petID, speciesID)
    local pet = { species = speciesID }
    if petID then
        local _, _, level = C_PetJournal.GetPetInfoByPetID(petID)
        local _, maxHealth, power, speed, rarity = C_PetJournal.GetPetStats(petID)
        if level and maxHealth and power and speed and rarity then
            pet.level, pet.quality = level, rarity - 1
            pet.health, pet.power, pet.speed = maxHealth, power, speed
        end
    end
    return pet
end

-- Mode automatique : TSM, ou Oribos Exchange si TSM ne connait pas la
-- mascotte. Les deux prix viennent toujours du meme addon : sinon l'ecart
-- comparerait des chiffres sans rapport.
local function AutoPair(pet)
    local first, second = P.TSM(pet, "DBMinBuyout"), P.TSM(pet, "DBRegionMarketAvg")
    if first or second then return first, second end
    return P.OE(pet, "market"), P.OE(pet, "region")
end

local function FromSource(pet, source)
    local kind, arg = source:match("^(%a+):(.+)$")
    if kind == "tsm" then return P.TSM(pet, arg) end
    if kind == "oe" then return P.OE(pet, arg) end
    return nil   -- "none"
end

-- Renvoie prix1, prix2 (cuivre ou nil).
function Prices.Get(petID, speciesID)
    if not speciesID then return nil, nil end
    local key = petID or speciesID
    local hit = cache[key]
    if not hit then
        local pet = Describe(petID, speciesID)
        local s1, s2 = ns.Get("first"), ns.Get("second")
        local a1, a2
        if s1 == "auto" or s2 == "auto" then a1, a2 = AutoPair(pet) end
        hit = {}
        if s1 == "auto" then hit[1] = a1 else hit[1] = FromSource(pet, s1) end
        if s2 == "auto" then hit[2] = a2 else hit[2] = FromSource(pet, s2) end
        cache[key] = hit
    end
    return hit[1], hit[2]
end

function Prices.Reset()
    wipe(cache)
    ns.MVL.RefreshPetList()
end

-- Fenetre fermee : RefreshPetList ne fait que marquer la liste a retrier.
ns.MVL.On("MVL_FRAME_HIDE", Prices.Reset)
