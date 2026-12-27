local addonName, ns = ...
if not ns.MVL then return end

-- ====================================================
-- OPTIONVALUES — un seul selecteur dans le panneau Options de MVL
-- (RegisterOptionControl) : son menu regroupe l'affichage, le choix
-- des deux prix et le seuil d'ecart.
-- ====================================================

local P = ns.Providers
local DIALOG = "MATCHVIEWERLOG_TSMPETVALUES_FORMULA"
local ALERTS = { 0, 10, 20, 30, 50, 100 }
local frame, picker

local function SourceLabel(source)
    if source == "auto" then return ns.L("SRC_AUTO") end
    if source == "none" then return ns.L("SRC_NONE") end
    if source == "oe:market" then return ns.L("SRC_OE_MARKET") end
    if source == "oe:region" then return ns.L("SRC_OE_REGION") end
    return (source:gsub("^tsm:", ""))
end

local function Sync()
    if not picker then return end
    local first, second = SourceLabel(ns.Get("first")), SourceLabel(ns.Get("second"))
    picker.fs:SetText(first == second and first or (first .. " / " .. second))
end

local function SetSource(slot, source)
    ns.Set(slot, source)
    Sync()
end

-- ---- Formule TSM libre ----

local function EditBoxOf(dialog)
    return dialog.GetEditBox and dialog:GetEditBox() or dialog.editBox or dialog.EditBox
end

local function AcceptFormula(dialog, slot)
    local text = strtrim(EditBoxOf(dialog):GetText() or "")
    if text == "" then return end
    local ok, err = P.ValidateTSM(text)
    if ok then
        SetSource(slot, "tsm:" .. text)
    else
        ns.Print(ns.L("FORMULA_INVALID"):format(err or text))
    end
end

StaticPopupDialogs[DIALOG] = {
    text = ns.L("FORMULA_PROMPT"),
    button1 = ACCEPT, button2 = CANCEL,
    hasEditBox = true, editBoxWidth = 300,
    OnShow = function(self, slot)
        local box = EditBoxOf(self)
        box:SetText(ns.Get(slot):match("^tsm:(.+)$") or "")
        box:HighlightText()
    end,
    OnAccept = AcceptFormula,
    EditBoxOnEnterPressed = function(box, slot)
        local dialog = box:GetParent()
        AcceptFormula(dialog, slot)
        dialog:Hide()
    end,
    EditBoxOnEscapePressed = function(box) box:GetParent():Hide() end,
    timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
}

-- ---- Menu ----

local function AddSourceMenu(root, slot, label)
    local menu = root:CreateButton(label)
    local current = ns.Get(slot)
    local listed = {}
    local function Add(source)
        listed[source] = true
        menu:CreateRadio(SourceLabel(source),
            function() return ns.Get(slot) == source end,
            function() SetSource(slot, source) end)
    end
    Add("auto")
    Add("none")
    if P.HasTSM() then
        menu:CreateDivider()
        menu:CreateTitle("TradeSkillMaster")
        for _, key in ipairs(P.TSMKeys()) do Add("tsm:" .. key) end
        if current:find("^tsm:") and not listed[current] then Add(current) end
        menu:CreateButton(ns.L("SRC_FORMULA"), function() StaticPopup_Show(DIALOG, nil, nil, slot) end)
    end
    if P.HasOE() then
        menu:CreateDivider()
        menu:CreateTitle("Oribos Exchange")
        Add("oe:market")
        Add("oe:region")
    end
end

local function OpenMenu(owner)
    if not (MenuUtil and MenuUtil.CreateContextMenu) then return end
    MenuUtil.CreateContextMenu(owner, function(_, root)
        root:SetTag("MVL_PETVALUES")
        root:CreateCheckbox(ns.L("MENU_SHOW"),
            function() return ns.Get("show") end,
            function() ns.Set("show", not ns.Get("show")) end)
        AddSourceMenu(root, "first", ns.L("MENU_FIRST"))
        AddSourceMenu(root, "second", ns.L("MENU_SECOND"))
        local alert = root:CreateButton(ns.L("MENU_ALERT"))
        for _, pct in ipairs(ALERTS) do
            alert:CreateRadio(pct == 0 and ns.L("ALERT_OFF") or (pct .. "%"),
                function() return ns.Get("alert") == pct end,
                function() ns.Set("alert", pct) end)
        end
    end)
end

local function AddStatus(name, ok)
    local state = ok and ("|cff40ff40" .. ns.L("STATE_ON") .. "|r") or ("|cffff6060" .. ns.L("STATE_OFF") .. "|r")
    GameTooltip:AddDoubleLine(name, state, 1, 1, 1)
end

local function Build(parent)
    if frame then return frame end
    frame = CreateFrame("Frame", nil, parent)
    frame:SetHeight(44)

    local lbl = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    lbl:SetPoint("TOPLEFT", 2, 0); lbl:SetText(ns.L("OPT_LABEL"))

    picker = ns.MVL.Picker(frame)
    picker:SetPoint("TOPLEFT", lbl, "BOTTOMLEFT", 0, -4)
    picker:SetPoint("RIGHT", frame, "RIGHT", -2, 0)
    picker:SetScript("OnClick", OpenMenu)
    picker:HookScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(ns.L("OPT_LABEL"), 1, 0.82, 0)
        GameTooltip:AddLine(ns.L("OPT_TIP"), 1, 1, 1, true)
        GameTooltip:AddLine(" ")
        AddStatus("TradeSkillMaster", P.HasTSM())
        AddStatus("Oribos Exchange", P.HasOE())
        GameTooltip:AddLine(ns.L("OPT_TIP_TSM"), 0.7, 0.7, 0.7, true)
        GameTooltip:Show()
    end)
    picker:HookScript("OnLeave", function() GameTooltip:Hide() end)

    Sync()
    return frame
end

ns.MVL.RegisterOptionControl({ build = Build, sync = Sync })
