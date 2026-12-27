local addonName, ns = ...
if not ns.MVL then return end

-- ====================================================
-- PETLIST — ligne de prix sous le nom des mascottes, et trois tris
-- (1er prix, 2e prix, ecart) dans le menu Options de MVL.
-- ====================================================

local Prices = ns.Prices
local GOLD_ICON = "|TInterface\\MoneyFrame\\UI-GoldIcon:0:0:2:0|t"

local function Gold(copper)
    if not copper then return "|cff808080-|r" end
    local g = math.floor(copper / 10000)
    if g < 1 then return "<1" .. GOLD_ICON end
    return BreakUpLargeNumbers(g) .. GOLD_ICON
end

-- Ecart du 1er prix par rapport au 2e : vert au-dessus, rouge en dessous.
local function Gap(first, second)
    local min = ns.Get("alert")
    if min <= 0 or not (first and second) then return "" end
    local pct = (first - second) / second * 100
    if math.abs(pct) < min then return "" end
    if pct > 999 then return "  |cff40ff40>+999%|r" end
    return ("  |cff%s%+.0f%%|r"):format(pct > 0 and "40ff40" or "ff6060", pct)
end

local function InfoText(petID, speciesID)
    if not ns.Get("show") then return nil end
    local first, second = Prices.Get(petID, speciesID)
    if not (first or second) then return nil end
    if ns.Get("second") == "none" then return Gold(first) end
    if ns.Get("first") == "none" then return Gold(second) end
    return Gold(first) .. " / " .. Gold(second) .. Gap(first, second)
end

ns.MVL.RegisterPetInfoProvider(InfoText)

-- Sans prix : nil, MVL range la mascotte apres les autres.
ns.MVL.RegisterPetSort({
    key = "petvalues_first", label = ns.L("SORT_FIRST"),
    value = function(petID, speciesID) return (Prices.Get(petID, speciesID)) end,
})
ns.MVL.RegisterPetSort({
    key = "petvalues_second", label = ns.L("SORT_SECOND"),
    value = function(petID, speciesID) return (select(2, Prices.Get(petID, speciesID))) end,
})
ns.MVL.RegisterPetSort({
    key = "petvalues_gap", label = ns.L("SORT_GAP"),
    value = function(petID, speciesID)
        local first, second = Prices.Get(petID, speciesID)
        return first and second and first - second or nil
    end,
})

-- Aucun addon de prix : on le dit une fois par session, a l'ouverture.
local warned = false
ns.MVL.On("MVL_FRAME_SHOW", function()
    if warned or ns.Providers.HasTSM() or ns.Providers.HasOE() then return end
    warned = true
    ns.Print(ns.L("NO_SOURCE"))
end)
