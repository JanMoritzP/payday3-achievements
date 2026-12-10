-- UE4SS / UMG widget backend for ui/render.lua.   GAME THREAD ONLY (see game/gamethread.lua).
-- Builds plain UMG widgets from Lua (no editor): UserWidget -> WidgetTree -> CanvasPanel -> our panels.
-- Style: PD3 fonts found in the widget dump (DIN Pro condensed), dark translucent cards, thin progress bars.
-- Every engine call is pcall'd; the first failure of each kind is logged ("UMG 'x' failed: ...") and the UI
-- degrades instead of crashing. Which strategy worked is logged once ("UI root via ...").
local Umg = {}

local ACCENT = { R = 0.25, G = 0.78, B = 0.58, A = 1 }      -- PD3 teal-green (contract frame / party badge)
local C = {  -- RGBA 0..1
    card    = { R = 0.02, G = 0.025, B = 0.03, A = 0.80 },
    toast   = { R = 0.02, G = 0.025, B = 0.03, A = 0.88 },
    menu    = { R = 0.01, G = 0.012, B = 0.015, A = 0.82 },
    title   = { R = 1.00, G = 1.00, B = 1.00, A = 1 },
    value   = { R = 0.86, G = 0.88, B = 0.88, A = 1 },
    note    = { R = 0.58, G = 0.61, B = 0.62, A = 1 },
    header  = { R = 1.00, G = 1.00, B = 1.00, A = 1 },
    category= ACCENT,
    tracked = ACCENT,
    active  = { R = 0.90, G = 0.91, B = 0.92, A = 1 },
    completed = ACCENT,
    locked  = { R = 0.42, G = 0.44, B = 0.46, A = 1 },
    blocked = { R = 0.80, G = 0.22, B = 0.20, A = 1 },
    toastBar= ACCENT,                                     -- hook / info popups
    btn     = { R = 0.08, G = 0.09, B = 0.10, A = 0.95 },
    btnHover= { R = 0.12, G = 0.32, B = 0.25, A = 1 },
    btnSel  = { R = 0.16, G = 0.50, B = 0.37, A = 1 },
    cardBtn = { R = 0.03, G = 0.035, B = 0.04, A = 0.85 },
    cardHover = { R = 0.08, G = 0.17, B = 0.14, A = 0.95 },
    clear   = { R = 0, G = 0, B = 0, A = 0 },
}
local SIZE = { header = 28, category = 17, title = 18, value = 15, note = 13, tracked = 13 }
local FONTS = {
    bold   = "/Game/UI/Assets/Fonts/Din_Pro/DINPro-CondMedium_Font.DINPro-CondMedium_Font",
    oswald = "/Game/UI/Assets/Fonts/TT_OswaldRegular/TT_Oswald-Regular_Font_WithSubFontFamilies.TT_Oswald-Regular_Font_WithSubFontFamilies",
}
-- Screen placement per root (anchors 0..1 of the screen, offset in px, alignment = pivot of the panel).
local PLACE = {
    hud_toasts  = { anchor = { 1, 0 },   offset = { -40, 140 }, align = { 1, 0 }, width = 380 },
    hud_tracked = { anchor = { 1, 0.5 }, offset = { -40, 0 },   align = { 1, 0.5 }, width = 380 },
    -- fixed size + fixed spot: the menu must not move or resize between pages / tabs
    menu        = { anchor = { 0.5, 0.5 }, offset = { 0, 0 },   align = { 0.5, 0.5 }, width = 900, height = 860 },
}

-- Crash breadcrumbs: while enabled, every engine step is written + flushed to ui_trace.txt BEFORE it runs,
-- so after a native crash (no Lua error, no log line) the last line of that file names the step that killed the game.
local Crumbs = { file = nil, path = nil, left = 0 }
function Umg.traceTo(path) Crumbs.path = path end
function Umg.traceBegin(label, budget)
    if not Crumbs.path then return end
    if Crumbs.file then pcall(function() Crumbs.file:close() end) end
    Crumbs.file = io.open(Crumbs.path, "w")
    Crumbs.left = budget or 3000
    if Crumbs.file then Crumbs.file:write("== " .. label .. "\n"); Crumbs.file:flush() end
end
function Umg.traceEnd()
    if Crumbs.file then Crumbs.file:write("== done (no crash)\n"); Crumbs.file:close(); Crumbs.file = nil end
end
local function crumb(s)
    if Crumbs.file and Crumbs.left > 0 then
        Crumbs.left = Crumbs.left - 1
        Crumbs.file:write(s, "\n"); Crumbs.file:flush()
    end
end

local warned = {}
local function safe(what, fn, ...)
    crumb(what)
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
local function new(name, outer) crumb("new " .. name); return StaticConstructObject(class(name), outer) end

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

-- Adds w to a handle's panel (VerticalBox or HorizontalBox) and returns the slot.
local function addTo(parent, w)
    crumb(parent.wrap and "AddChildToWrapBox" or parent.row and "AddChildToHorizontalBox" or "AddChildToVerticalBox")
    if parent.wrap then return parent.box:AddChildToWrapBox(w) end
    if parent.row then return parent.box:AddChildToHorizontalBox(w) end
    return parent.box:AddChildToVerticalBox(w)
end
local function child(parent, extra)  -- handle for something living in parent's tree/root
    local h = { tree = parent.tree, name = parent.name, buttons = parent.buttons }
    for k, v in pairs(extra) do h[k] = v end
    return h
end

-- Clickable: an invisible Button (its default engine style has a white outline) holding a Border that draws the
-- look. Hover is shown by re-tinting the Border while polling (pollClicks). No FButtonStyle struct round-trip.
local function makeButton(tree, buttons, action, color, hover, pad)
    local btn = new("Button", tree)
    safe("button color", function() btn:SetBackgroundColor(C.clear) end)
    local frame = new("Border", tree)
    safe("button frame", function() frame:SetBrushColor(color); frame:SetPadding(pad) end)
    crumb("button:AddChild(frame)")
    local slot = btn:AddChild(frame)
    safe("button slot", function()
        slot:SetHorizontalAlignment(0); slot:SetVerticalAlignment(0); slot:SetPadding(margin(0, 0))
    end)
    if buttons then buttons[#buttons + 1] = { w = btn, frame = frame, action = action, down = false, color = color, hover = hover } end
    return btn, frame
end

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

-- Is a UObject still alive? UE4SS's IsValid checks the object array without reading the object's properties,
-- so it is safe on a widget the engine already destroyed (reading anything else from one crashed the game).
local function alive(o)
    if o == nil then return false end
    local ok, v = pcall(function() return o:IsValid() end)
    return ok and v == true
end
Umg.alive = alive

function Umg.new()
    local self = { strategy = nil, _roots = {} }

    -- A root handle is usable only while its top widget and its panel still exist.
    function self.alive(h) return h ~= nil and alive(h.widget) and alive(h.box) end

    -- Level change: take our widgets off the screen (only those still alive) and forget every handle.
    function self.dropAll()
        for _, h in ipairs(self._roots) do
            if alive(h.widget) then pcall(function() h.widget:RemoveFromParent() end) end
        end
        self._roots = {}
        if self.strategy == "host" then self.strategy = nil end
    end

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
                    -- never let our full-screen canvas swallow the mouse (the game's own menus must stay clickable)
                    pcall(function() canvas:SetVisibility(4) end)
                    pcall(function() user:SetVisibility(name == "menu" and 1 or 3) end)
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
            if p.height then safe("height", function() size:SetHeightOverride(p.height) end) end
            local box = new("VerticalBox", tree)
            crumb("size:AddChild(box)"); size:AddChild(box)
            place(canvas, size, name)
            if name == "menu" then  -- menu gets its own background card
                local border = new("Border", tree)
                safe("menu bg", function() border:SetBrushColor(C.menu); border:SetPadding(margin(24, 18)) end)
                safe("menu clip", function() border:SetClipping(1) end)   -- ClipToBounds: overflow never leaves the panel
                crumb("menu bg swap"); size:ClearChildren(); size:AddChild(border)
                local inner = new("VerticalBox", tree)
                crumb("border:AddChild"); border:AddChild(inner)
                box = inner
            end
            local h = { widget = user or size, box = box, tree = tree, name = name, buttons = name == "menu" and {} or nil,
                     clickable = name == "menu", user = user }
            self._roots[#self._roots + 1] = h
            return h
        end)
    end

    function self.clear(h)
        if not h then return end
        if h.buttons then for i = #h.buttons, 1, -1 do h.buttons[i] = nil end end
        safe("clear", function() h.box:ClearChildren() end)
    end

    -- kind "card": Border (dark, padded) > VerticalBox; with `action` a Button instead of a Border (clickable).
    -- kind "row": HorizontalBox; other kinds: VerticalBox
    function self.addBox(parent, kind, action)
        return safe("box", function()
            local tree = parent.tree
            if kind == "card" then
                local frame
                local outer
                if action and parent.buttons then
                    outer, frame = makeButton(tree, parent.buttons, action, C.cardBtn, C.cardHover, margin(14, 8))
                else
                    frame = new("Border", tree)
                    safe("card style", function()
                        frame:SetBrushColor(parent.name == "hud_toasts" and C.toast or C.card)
                        frame:SetPadding(margin(14, 10))
                    end)
                end
                local inner = new("VerticalBox", tree)
                crumb("card frame:AddChild"); frame:AddChild(inner)
                local slot = addTo(parent, outer or frame)
                safe("card gap", function() slot:SetPadding(margin(0, 0, 0, 6)) end)
                return child(parent, { widget = outer or frame, box = inner })
            end
            if kind == "wrap" then   -- tab ribbon: wraps to a second line instead of running off the panel
                local ok, wb = pcall(new, "WrapBox", tree)
                if ok and wb then
                    local slot = addTo(parent, wb)
                    safe("wrap gap", function() slot:SetPadding(margin(0, 4, 0, 6)) end)
                    safe("wrap inner", function() wb:SetInnerSlotPadding({ X = 6, Y = 6 }) end)
                    return child(parent, { widget = wb, box = wb, row = true, wrap = true })
                end
                kind = "row"
            end
            if kind == "row" then
                local row = new("HorizontalBox", tree)
                local slot = addTo(parent, row)
                safe("row gap", function() slot:SetPadding(margin(0, 6, 0, 6)) end)
                return child(parent, { widget = row, box = row, row = true })
            end
            local box = new("VerticalBox", tree)
            local slot = addTo(parent, box)
            if kind == "fill" and parent.row then  -- takes the remaining width of a row
                safe("fill", function() slot:SetSize({ SizeRule = 1, Value = 1.0 }) end)
            end
            return child(parent, { widget = box, box = box })
        end)
    end

    -- Clickable button with a text label. Clicks are detected by pollClicks() (no delegates needed from Lua).
    function self.addButton(parent, label, action, selected)
        return safe("button", function()
            local btn, frame = makeButton(parent.tree, parent.buttons, action, selected and C.btnSel or C.btn,
                selected and C.btnSel or C.btnHover, margin(parent.wrap and 10 or 14, 5))
            local tb = new("TextBlock", parent.tree)
            tb:SetText(text(label))
            safe("font", function() local f = fontInfo("title"); if f then f.Size = 16; tb:SetFont(f) end end)
            safe("color", function() tb:SetColorAndOpacity({ SpecifiedColor = C.title, ColorUseRule = 0 }) end)
            crumb("frame:AddChild(label)"); frame:AddChild(tb)
            local slot = addTo(parent, btn)
            if not parent.wrap then safe("button gap", function() slot:SetPadding(margin(0, 0, 8, 0)) end) end
            if parent.row and not parent.wrap then safe("button valign", function() slot:SetVerticalAlignment(2) end) end
            return child(parent, { widget = btn, label = tb })
        end)
    end

    -- Returns the actions of buttons pressed since the last poll (rising edge of IsPressed). Game thread, ~20x/s.
    function self.pollClicks(root)
        local out = {}
        if not root or not root.buttons then return out end
        for _, b in ipairs(root.buttons) do
            crumb("IsPressed " .. b.action)
            local ok, pressed = pcall(function() return b.w:IsPressed() end)
            pressed = ok and pressed == true
            if pressed and not b.down then out[#out + 1] = b.action end
            b.down = pressed
            if b.frame then
                local okh, hov = pcall(function() return b.w:IsHovered() end)
                hov = okh and hov == true
                if hov ~= b.hovered then
                    b.hovered = hov
                    pcall(function() b.frame:SetBrushColor(hov and b.hover or b.color) end)
                end
            end
        end
        return out
    end

    function self.addText(parent, s, style, align)
        return safe("text", function()
            local tb = new("TextBlock", parent.tree)
            crumb("SetText " .. tostring(s):sub(1, 40)); tb:SetText(text(s))
            safe("font", function() local f = fontInfo(style); if f then tb:SetFont(f) end end)
            safe("color", function() tb:SetColorAndOpacity({ SpecifiedColor = C[style] or C.value, ColorUseRule = 0 }) end)
            if not parent.row then safe("wrap", function() tb:SetAutoWrapText(true) end) end
            if align == "right" then safe("justify", function() tb:SetJustification(2) end) end
            local slot = addTo(parent, tb)
            if style == "category" then safe("cat gap", function() slot:SetPadding(margin(0, 8, 0, 4)) end) end
            if parent.row and align == "right" then safe("right gap", function() slot:SetPadding(margin(12, 0, 0, 0)) end) end
            if parent.row then safe("row valign", function() slot:SetVerticalAlignment(2) end) end  -- VAlign_Center
            return child(parent, { widget = tb, box = parent.box })
        end)
    end

    function self.addBar(parent, fraction, state)
        local h = safe("bar", function()
            local size = new("SizeBox", parent.tree)
            safe("bar size", function() size:SetHeightOverride(6) end)
            local bar = new("ProgressBar", parent.tree)
            size:AddChild(bar)
            local slot = addTo(parent, size)
            safe("bar gap", function() slot:SetPadding(margin(0, 4, 0, 4)) end)
            return child(parent, { widget = size, bar = bar, box = parent.box })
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
    -- Clickable roots (menu) use SelfHitTestInvisible so their buttons receive the mouse; everything else ignores it.
    function self.setVisible(h, v)
        if h then safe("setVisible", function() h.widget:SetVisibility(v and (h.clickable and 4 or 3) or 1) end) end
    end

    -- Mouse cursor + UI input while the menu is open. In the main menu the cursor is already on: leave input alone.
    -- In a heist: show the cursor and switch to UI-only input (no shooting / looking around); restore on close.
    -- (UE4SS key binds read the keyboard directly, so F7 still closes the menu in UI-only mode.)
    local saved
    local function localPC()
        for _, n in ipairs({ "BP_PlayerController_C", "PlayerController" }) do
            crumb("FindAllOf " .. n)
            local ok, all = pcall(FindAllOf, n)
            if ok and all then
                for _, pc in ipairs(all) do
                    local isLocal = false
                    pcall(function() isLocal = pc:IsValid() and pc:IsLocalController() end)
                    if isLocal then return pc end
                end
            end
        end
    end
    function self.setMenuInput(open, root)
        local wbl = StaticFindObject("/Script/UMG.Default__WidgetBlueprintLibrary")
        if open then
            local pc = localPC()
            if not pc or not wbl then log("menu input: no local player controller / WidgetBlueprintLibrary"); return end
            local had = safe("cursor read", function() return pc.bShowMouseCursor end)
            if had == true then saved = nil; log("menu input: cursor already visible, input left alone"); return end
            saved = { pc = pc }
            safe("cursor on", function() pc.bShowMouseCursor = true end)
            local focus = root and root.user
            local ok = safe("input UI only", function() wbl:SetInputMode_UIOnlyEx(pc, focus, 0, false); return true end)
            if not ok then safe("input game+UI", function() wbl:SetInputMode_GameAndUIEx(pc, focus, 0, false, false) end) end
            log("menu input: cursor on, UI input")
        elseif saved then
            local pc = saved.pc; saved = nil
            if not alive(pc) then log("menu input: player controller gone (level change), nothing to restore"); return end
            safe("cursor off", function() pc.bShowMouseCursor = false end)
            if wbl then safe("input game only", function() wbl:SetInputMode_GameOnly(pc, false) end) end
            log("menu input: restored game input")
        end
    end
    self.traceBegin, self.traceEnd = Umg.traceBegin, Umg.traceEnd
    return self
end

return Umg
