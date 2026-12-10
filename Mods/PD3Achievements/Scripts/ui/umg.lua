-- UE4SS / UMG widget backend for ui/render.lua.   GAME THREAD ONLY (see game/gamethread.lua).
-- Builds plain UMG widgets from Lua (no editor): UserWidget -> WidgetTree -> CanvasPanel -> our panels.
-- Style: PD3 fonts found in the widget dump (DIN Pro condensed), dark translucent cards, thin progress bars.
-- Every engine call is pcall'd; the first failure of each kind is logged ("UMG 'x' failed: ...") and the UI
-- degrades instead of crashing. Which strategy worked is logged once ("UI root via ...").
local Umg = {}

local C = {  -- RGBA 0..1
    card    = { R = 0.02, G = 0.02, B = 0.03, A = 0.82 },
    toast   = { R = 0.02, G = 0.02, B = 0.03, A = 0.90 },
    menu    = { R = 0.01, G = 0.01, B = 0.02, A = 0.92 },
    title   = { R = 1.00, G = 1.00, B = 1.00, A = 1 },
    value   = { R = 0.80, G = 0.82, B = 0.85, A = 1 },
    note    = { R = 0.55, G = 0.57, B = 0.60, A = 1 },
    header  = { R = 1.00, G = 1.00, B = 1.00, A = 1 },
    category= { R = 0.95, G = 0.75, B = 0.20, A = 1 },
    barBack = { R = 1.00, G = 1.00, B = 1.00, A = 0.12 },
    active  = { R = 0.92, G = 0.92, B = 0.95, A = 1 },
    completed = { R = 0.95, G = 0.75, B = 0.20, A = 1 },
    locked  = { R = 0.45, G = 0.45, B = 0.50, A = 1 },
    blocked = { R = 0.80, G = 0.20, B = 0.20, A = 1 },
    toastBar= { R = 0.20, G = 0.75, B = 0.70, A = 1 },   -- hook / info popups
}
local SIZE = { header = 28, category = 18, title = 18, value = 15, note = 13 }
local FONTS = {
    bold   = "/Game/UI/Assets/Fonts/Din_Pro/DINPro-CondMedium_Font.DINPro-CondMedium_Font",
    oswald = "/Game/UI/Assets/Fonts/TT_OswaldRegular/TT_Oswald-Regular_Font_WithSubFontFamilies.TT_Oswald-Regular_Font_WithSubFontFamilies",
}
-- Screen placement per root (anchors 0..1 of the screen, offset in px, alignment = pivot of the panel).
local PLACE = {
    hud_toasts  = { anchor = { 1, 0 },   offset = { -40, 140 }, align = { 1, 0 }, width = 380 },
    hud_tracked = { anchor = { 1, 0.5 }, offset = { -40, 0 },   align = { 1, 0.5 }, width = 380 },
    menu        = { anchor = { 0.5, 0.5 }, offset = { 0, 0 },   align = { 0.5, 0.5 }, width = 760 },
}

local warned = {}
local function safe(what, fn, ...)
    local ok, res = pcall(fn, ...)
    if not ok and not warned[what] then warned[what] = true; print("[PD3Ach] UMG '" .. what .. "' failed: " .. tostring(res)) end
    if ok then return res end
end
local function log(m) print("[PD3Ach] " .. m) end

local classCache = {}
local function class(name)
    if classCache[name] == nil then classCache[name] = StaticFindObject("/Script/UMG." .. name) or false end
    return classCache[name] or nil
end
local function new(name, outer) return StaticConstructObject(class(name), outer) end

-- FText from a Lua string: UE4SS's FText() if present, else KismetTextLibrary.
local kismetText
local function text(s)
    s = tostring(s or "")
    if FText then local ok, t = pcall(FText, s); if ok and t then return t end end
    kismetText = kismetText or StaticFindObject("/Script/Engine.Default__KismetTextLibrary")
    return kismetText:Conv_StringToText(s)
end

local fontCache = {}
local function fontInfo(style)
    local path = (style == "header" or style == "category" or style == "title") and FONTS.bold or FONTS.bold
    if fontCache[path] == nil then fontCache[path] = StaticFindObject(path) or false end
    if not fontCache[path] then return nil end
    return { FontObject = fontCache[path], Size = SIZE[style] or 15 }
end

local function margin(l, t, r, b) return { Left = l, Top = t, Right = r or l, Bottom = b or t } end

local function getOuter()
    for _, n in ipairs({ "PD3_GameInstance_C", "SBZGameInstance", "GameInstance" }) do
        local ok, gi = pcall(FindFirstOf, n)
        if ok and gi then local valid = true; pcall(function() valid = gi:IsValid() end); if valid then return gi end end
    end
end

-- Host canvas inside the game's own HUD (fallback when our own UserWidget cannot be added to the viewport).
local function hostCanvas()
    for _, n in ipairs({ "WBP_UI_SharedHUD_C", "WBP_UI_SM_ActionPhase_C" }) do
        local ok, w = pcall(FindFirstOf, n)
        if ok and w then
            local root = safe("host root", function() return w.WidgetTree.RootWidget end)
            if root and safe("host canvas check", function() return root:IsA(class("CanvasPanel")) end) then return root, w end
        end
    end
end

function Umg.new()
    local self = { strategy = nil }

    -- Places `content` on a canvas according to PLACE[name].
    local function place(canvas, content, name)
        local p = PLACE[name] or PLACE.hud_toasts
        local slot = canvas:AddChildToCanvas(content)
        safe("slot", function()
            slot:SetAnchors({ Minimum = { X = p.anchor[1], Y = p.anchor[2] }, Maximum = { X = p.anchor[1], Y = p.anchor[2] } })
            slot:SetAlignment({ X = p.align[1], Y = p.align[2] })
            slot:SetPosition({ X = p.offset[1], Y = p.offset[2] })
            slot:SetAutoSize(true)
        end)
    end

    -- root(name) -> { widget = <visibility target>, box = <VerticalBox to add children>, tree = <outer> }
    function self.root(name)
        return safe("root " .. name, function()
            local p = PLACE[name] or PLACE.hud_toasts
            -- Strategy A: our own UserWidget in the viewport.
            local outer = getOuter()
            local user, tree, canvas
            if outer and self.strategy ~= "host" then
                local ok = pcall(function()
                    user = new("UserWidget", outer)
                    tree = new("WidgetTree", user)
                    user.WidgetTree = tree
                    canvas = new("CanvasPanel", tree)
                    tree.RootWidget = canvas
                    user:AddToViewport(name == "menu" and 60 or 50)
                end)
                if not ok then user = nil end
            end
            if user and not self.strategy then self.strategy = "viewport"; log("UI root via own UserWidget (viewport)") end
            -- Strategy B: attach to the game's HUD canvas.
            if not user then
                local host, hostWidget = hostCanvas()
                if not host then error("no outer and no host HUD canvas (are you in a heist?)") end
                canvas, tree = host, hostWidget.WidgetTree
                if self.strategy ~= "host" then self.strategy = "host"; log("UI root via game HUD canvas (" .. tostring(hostWidget:GetFullName()) .. ")") end
            end
            -- Panel: SizeBox(width) > VerticalBox
            local size = new("SizeBox", tree)
            safe("size", function() size:SetWidthOverride(p.width) end)
            local box = new("VerticalBox", tree)
            size:AddChild(box)
            place(canvas, size, name)
            if name == "menu" then  -- menu gets its own background card
                local border = new("Border", tree)
                safe("menu bg", function() border:SetBrushColor(C.menu); border:SetPadding(margin(24, 18)) end)
                size:ClearChildren(); size:AddChild(border)
                local inner = new("VerticalBox", tree)
                border:AddChild(inner)
                box = inner
            end
            return { widget = user or size, box = box, tree = tree, name = name }
        end)
    end

    function self.clear(h) if h then safe("clear", function() h.box:ClearChildren() end) end end

    -- kind "card": Border (dark, padded) > VerticalBox; other kinds: VerticalBox
    function self.addBox(parent, kind)
        return safe("box", function()
            local tree = parent.tree
            if kind == "card" then
                local border = new("Border", tree)
                safe("card style", function()
                    border:SetBrushColor(parent.name == "hud_toasts" and C.toast or C.card)
                    border:SetPadding(margin(14, 10))
                end)
                local inner = new("VerticalBox", tree)
                border:AddChild(inner)
                local slot = parent.box:AddChildToVerticalBox(border)
                safe("card gap", function() slot:SetPadding(margin(0, 0, 0, 8)) end)
                return { widget = border, box = inner, tree = tree, name = parent.name }
            end
            local box = new("VerticalBox", tree)
            parent.box:AddChildToVerticalBox(box)
            return { widget = box, box = box, tree = tree, name = parent.name }
        end)
    end

    function self.addText(parent, s, style)
        return safe("text", function()
            local tb = new("TextBlock", parent.tree)
            tb:SetText(text(s))
            safe("font", function() local f = fontInfo(style); if f then tb:SetFont(f) end end)
            safe("color", function() tb:SetColorAndOpacity({ SpecifiedColor = C[style] or C.value, ColorUseRule = 0 }) end)
            safe("wrap", function() tb:SetAutoWrapText(true) end)
            local slot = parent.box:AddChildToVerticalBox(tb)
            if style == "category" then safe("cat gap", function() slot:SetPadding(margin(0, 10, 0, 4)) end) end
            return { widget = tb, box = parent.box, tree = parent.tree, name = parent.name }
        end)
    end

    function self.addBar(parent, fraction, state)
        local h = safe("bar", function()
            local size = new("SizeBox", parent.tree)
            safe("bar size", function() size:SetHeightOverride(6) end)
            local bar = new("ProgressBar", parent.tree)
            size:AddChild(bar)
            safe("bar back", function()
                local st = bar.WidgetStyle
                st.BackgroundImage.TintColor = { SpecifiedColor = C.barBack, ColorUseRule = 0 }
                bar:SetWidgetStyle(st)
            end)
            local slot = parent.box:AddChildToVerticalBox(size)
            safe("bar gap", function() slot:SetPadding(margin(0, 4, 0, 4)) end)
            return { widget = size, bar = bar, box = parent.box, tree = parent.tree, name = parent.name }
        end)
        if h then self.setBar(h, fraction, state) end
        return h
    end

    function self.setText(h, s) if h then safe("setText", function() h.widget:SetText(text(s)) end) end end
    function self.setBar(h, fraction, state)
        if h then safe("setBar", function()
            h.bar:SetPercent(math.max(0, math.min(1, fraction or 0)))
            h.bar:SetFillColorAndOpacity(state == "toast" and C.toastBar or (C[state] or C.active))
        end) end
    end
    -- ESlateVisibility: 0 Visible, 1 Collapsed, 2 Hidden, 3 HitTestInvisible, 4 SelfHitTestInvisible
    function self.setVisible(h, v) if h then safe("setVisible", function() h.widget:SetVisibility(v and 3 or 1) end) end end
    return self
end

return Umg
