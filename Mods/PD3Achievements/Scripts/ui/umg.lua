-- UE4SS / UMG widget backend for ui/render.lua.   GAME THREAD ONLY (see game/gamethread.lua).
-- Builds plain UMG widgets from Lua (no editor): UserWidget -> WidgetTree -> CanvasPanel -> our panels.
-- Style: PD3 fonts found in the widget dump (DIN Pro condensed), dark translucent cards, thin progress bars.
-- Every engine call is pcall'd; the first failure of each kind is logged ("UMG 'x' failed: ...") and the UI
-- degrades instead of crashing. Which strategy worked is logged once ("UI root via ...").
local Umg = {}

-- Colors are written as sRGB 0..255 (what you see in a screenshot) and converted to the LINEAR values UMG expects.
-- (Passing sRGB-looking numbers straight in made every dark tone come out as a washed-out grey.)
local function lin(r, g, b, a)
    local function c(v) v = v / 255; if v <= 0.04045 then return v / 12.92 end; return ((v + 0.055) / 1.055) ^ 2.4 end
    return { R = c(r), G = c(g), B = c(b), A = a or 1 }
end
Umg.lin = lin
local function ACCENT() return lin(60, 200, 145) end       -- PD3 green
local C = {
    card    = lin(8, 9, 10, 0.88),
    toast   = lin(8, 9, 10, 0.92),
    menu    = lin(0, 0, 0, 0.80),
    title   = lin(255, 255, 255),
    value   = lin(225, 228, 228),
    note    = lin(150, 155, 158),
    header  = lin(255, 255, 255),
    category= ACCENT(),
    tracked = ACCENT(),
    active  = lin(230, 232, 234),
    completed = ACCENT(),
    locked  = lin(110, 114, 118),
    blocked = lin(210, 70, 60),
    toastBar= ACCENT(),                                     -- hook / info popups
    btn     = lin(18, 20, 22, 0.95),
    btnHover= lin(30, 80, 62),
    btnSel  = lin(42, 150, 105),
    cardBtn = lin(10, 11, 12, 0.90),
    cardHover = lin(22, 40, 34, 0.95),
    clear   = { R = 0, G = 0, B = 0, A = 0 },
    -- loadout-screen look
    hero    = lin(255, 255, 255),
    sub     = lin(255, 255, 255),
    tag     = ACCENT(),
    tab     = lin(200, 203, 205),
    tabSel  = lin(255, 255, 255),
    slash   = lin(120, 124, 126),
    key     = lin(10, 10, 10),
    keyLabel= lin(255, 255, 255),
    action  = lin(20, 14, 6),
    tileTitle = lin(255, 255, 255),
    tileDim = lin(140, 145, 148),
    tileCat = lin(110, 170, 140),
    progress= lin(220, 223, 225),
    unlocked= ACCENT(),
    warn    = lin(215, 90, 75),
}
-- Frame colors (Borders), loadout screen: near-black, like the rest of the game's menus
local F = {
    root      = lin(0, 0, 0, 0.72),
    strip     = lin(0, 0, 0, 0.75),
    tabSel    = lin(42, 160, 110),
    tabHover  = lin(26, 60, 46),
    tabLine   = lin(80, 220, 160),
    panel     = lin(0, 0, 0, 0.55),
    edge      = ACCENT(),
    tile      = lin(10, 11, 12, 0.94),
    tileHover = lin(22, 32, 28, 0.97),
    outline   = lin(62, 66, 69),
    outlineSel= ACCENT(),
    keycap    = lin(238, 238, 238),
    orange    = lin(232, 158, 40),
    orangeHover = lin(250, 185, 80),
    nav       = lin(16, 17, 18, 0.95),
    navHover  = lin(30, 70, 54),
}
Umg.F = F
local SIZE = { header = 28, category = 17, title = 18, value = 15, note = 13, tracked = 13,
               hero = 38, sub = 22, tag = 11, tab = 14, tabSel = 14, slash = 18, key = 12, keyLabel = 14, action = 15,
               tileTitle = 16, tileDim = 12, tileCat = 11, progress = 13, unlocked = 12, warn = 12 }
-- Heavy title font: the loadout screen uses a bold DIN; take the first of these UFont assets that is loaded.
local HEAVY = { "/Game/UI/Assets/Fonts/Din_Pro/DINPro-Bold_Font.DINPro-Bold_Font",
                "/Game/UI/Assets/Fonts/Din_Pro/DINPro-CondBold_Font.DINPro-CondBold_Font",
                "/Game/UI/Assets/Fonts/Din_Pro/DINPro-Black_Font.DINPro-Black_Font",
                "/Game/UI/Assets/Fonts/Din_Pro/DINPro_Font.DINPro_Font" }
local HEAVY_STYLES = { hero = true, sub = true, action = true, tabSel = true, tileTitle = true, keyLabel = true }
local FONTS = {
    bold   = "/Game/UI/Assets/Fonts/Din_Pro/DINPro-CondMedium_Font.DINPro-CondMedium_Font",
    oswald = "/Game/UI/Assets/Fonts/TT_OswaldRegular/TT_Oswald-Regular_Font_WithSubFontFamilies.TT_Oswald-Regular_Font_WithSubFontFamilies",
}
-- Screen placement per root (anchors 0..1 of the screen, offset in px, alignment = pivot of the panel).
local PLACE = {
    hud_toasts  = { anchor = { 1, 0 },   offset = { -40, 140 }, align = { 1, 0 }, width = 380 },
    hud_tracked = { anchor = { 1, 0.5 }, offset = { -40, 0 },   align = { 1, 0.5 }, width = 380 },
    -- fixed size + fixed spot: the menu must not move or resize between pages / tabs
    menu        = { anchor = { 0.5, 0.5 }, offset = { 0, 0 },   align = { 0.5, 0.5 }, width = 1040, height = 700 },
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
        pcall(function() Crumbs.file:write(tostring(s), "\n"); Crumbs.file:flush() end)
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
local heavyPath
local function fontInfo(style)
    local path = FONTS.bold
    if HEAVY_STYLES[style] then
        if heavyPath == nil then
            heavyPath = false
            for _, p in ipairs(HEAVY) do
                local ok, f = pcall(StaticFindObject, p)
                if ok and f then
                    local valid = true; pcall(function() valid = f:IsValid() end)
                    if valid then heavyPath = p; fontCache[p] = f; break end
                end
            end
            print("[PD3Ach] title font: " .. (heavyPath or "none of the bold DIN fonts is loaded, using DINPro-CondMedium"))
        end
        if heavyPath then path = heavyPath end
    end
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
                safe("menu bg", function() border:SetBrushColor(F.root); border:SetPadding(margin(24, 16)) end)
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
            if kind == "row" or kind == "line" then   -- "line": a row without the vertical gap (dense tiles)
                local row = new("HorizontalBox", tree)
                local slot = addTo(parent, row)
                if kind == "row" then safe("row gap", function() slot:SetPadding(margin(0, 6, 0, 6)) end) end
                return child(parent, { widget = row, box = row, row = true })
            end
            local box = new("VerticalBox", tree)
            local slot = addTo(parent, box)
            if kind == "fill" then  -- takes the remaining width of a row / height of a column
                safe("fill", function() slot:SetSize({ SizeRule = 1, Value = 1.0 }) end)
            end
            return child(parent, { widget = box, box = box })
        end)
    end

    -- Generic framed box: [SizeBox w/h] > [Button if action] > [outline Border] > fill Border > Vertical/HorizontalBox.
    -- o = { color, hover, outline, outlineWidth, pad = {l,t,r,b}, width, height, row, action, fill, slotPad = {l,t,r,b},
    --       valign = 0..3 (in a row), halign }
    function self.addFrame(parent, o)
        return safe("frame", function()
            local tree = parent.tree
            local top, size, btn, outline
            if o.width or o.height then
                size = new("SizeBox", tree)
                safe("frame size", function()
                    if o.width then size:SetWidthOverride(o.width) end
                    if o.height then size:SetHeightOverride(o.height) end
                end)
                top = size
            end
            local holder = size
            if o.action and parent.buttons then
                btn = new("Button", tree)
                safe("button color", function() btn:SetBackgroundColor(C.clear) end)
                if holder then crumb("size:AddChild(btn)"); holder:AddChild(btn) end
                top = top or btn
                holder = btn
            end
            if o.outline then
                outline = new("Border", tree)
                local w = o.outlineWidth or 1
                safe("outline", function() outline:SetBrushColor(o.outline); outline:SetPadding(margin(w, w)) end)
                if holder then
                    crumb("holder:AddChild(outline)")
                    local sl = holder:AddChild(outline)
                    if btn and holder == btn then safe("btn slot", function() sl:SetHorizontalAlignment(0); sl:SetVerticalAlignment(0); sl:SetPadding(margin(0, 0)) end) end
                end
                top = top or outline
                holder = outline
            end
            local fill = new("Border", tree)
            local pad = o.pad or { 0, 0, 0, 0 }
            safe("fill style", function() fill:SetBrushColor(o.color or C.clear); fill:SetPadding(margin(pad[1], pad[2], pad[3], pad[4])) end)
            if holder then
                crumb("holder:AddChild(fill)")
                local sl = holder:AddChild(fill)
                if btn and holder == btn then safe("btn slot", function() sl:SetHorizontalAlignment(0); sl:SetVerticalAlignment(0); sl:SetPadding(margin(0, 0)) end) end
            end
            top = top or fill
            local content = new(o.row and "HorizontalBox" or "VerticalBox", tree)
            crumb("fill:AddChild(content)"); fill:AddChild(content)
            local slot = addTo(parent, top)
            if o.fill then safe("frame fill", function() slot:SetSize({ SizeRule = 1, Value = 1.0 }) end) end
            if o.slotPad then local p = o.slotPad; safe("frame pad", function() slot:SetPadding(margin(p[1], p[2], p[3], p[4])) end) end
            if parent.row and o.valign then safe("frame valign", function() slot:SetVerticalAlignment(o.valign) end) end
            if not parent.row and o.halign then safe("frame halign", function() slot:SetHorizontalAlignment(o.halign) end) end
            if btn then
                parent.buttons[#parent.buttons + 1] = { w = btn, frame = fill, action = o.action, down = false,
                    color = o.color or C.clear, hover = o.hover or o.color or C.clear }
            end
            return child(parent, { widget = top, box = content, row = o.row, outline = outline, fill = fill })
        end)
    end

    -- Solid line / bar: w or h in px (the other dimension stretches).
    function self.addLine(parent, w, h, color, slotPad)
        return safe("line", function()
            local size = new("SizeBox", parent.tree)
            safe("line size", function()
                if w then size:SetWidthOverride(w) end
                if h then size:SetHeightOverride(h) end
            end)
            local b = new("Border", parent.tree)
            safe("line color", function() b:SetBrushColor(color) end)
            size:AddChild(b)
            local slot = addTo(parent, size)
            if slotPad then safe("line pad", function() slot:SetPadding(margin(slotPad[1], slotPad[2], slotPad[3], slotPad[4])) end) end
            return child(parent, { widget = size, box = parent.box })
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
            if not parent.row and align ~= "clip" then safe("wrap", function() tb:SetAutoWrapText(true) end) end
            if align == "clip" then safe("clip", function() tb:SetClipping(1) end) end
            if align == "right" then safe("justify", function() tb:SetJustification(2) end) end
            if align == "center" then safe("justify", function() tb:SetJustification(1) end) end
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
    -- text + its style color (in-place updates, no rebuild)
    function self.setTextStyle(h, s, style)
        if h then safe("setTextStyle", function()
            h.widget:SetText(text(s))
            h.widget:SetColorAndOpacity({ SpecifiedColor = C[style] or C.value, ColorUseRule = 0 })
        end) end
    end
    -- outline color / width of an addFrame box
    function self.setOutline(h, color, width)
        if h and h.outline then safe("setOutline", function()
            h.outline:SetBrushColor(color)
            if width then h.outline:SetPadding(margin(width, width)) end
        end) end
    end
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
    self.F, self.C = F, C
    return self
end

return Umg
