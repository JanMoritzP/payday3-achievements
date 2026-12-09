-- UE4SS / UMG widget backend for ui/render.lua.   *** UNVERIFIED IN-GAME (phase 3) ***
-- Written against the commonly used UE4SS Lua widget pattern: StaticConstructObject on /Script/UMG classes,
-- AddChildTo*, SetText(FText(..)), ProgressBar:SetPercent. Property/class names may need adjusting when we can
-- run it. Every call is pcall'd: a failure logs once and the UI degrades instead of crashing the game.
local Umg = {}

local COLORS = {  -- RGBA 0..1
    active = { R = 0.25, G = 0.60, B = 1.00, A = 1 }, completed = { R = 1.00, G = 0.78, B = 0.15, A = 1 },
    locked = { R = 0.45, G = 0.45, B = 0.50, A = 1 },  blocked   = { R = 0.80, G = 0.20, B = 0.20, A = 1 },
    toast  = { R = 0.25, G = 0.60, B = 1.00, A = 1 },
}
local FONT = { header = 26, category = 22, title = 20, value = 16, note = 14 }

local warned = {}
local function safe(what, fn, ...)
    local ok, res = pcall(fn, ...)
    if not ok and not warned[what] then warned[what] = true; print("[PD3Ach] UMG '" .. what .. "' failed: " .. tostring(res)) end
    return ok and res or nil
end

local function class(path) return StaticFindObject(path) end

-- Creates a full-screen UserWidget with a vertical box as content. outerObj: the PlayerController / GameInstance.
function Umg.new(getOuter, zOrder)
    local self = {}
    local function make(path, outer) return StaticConstructObject(class(path), outer or getOuter()) end

    function self.root(name)
        return safe("root", function()
            local widget = make("/Script/UMG.UserWidget")
            widget.WidgetTree = StaticConstructObject(class("/Script/UMG.WidgetTree"), widget)
            local box = StaticConstructObject(class("/Script/UMG.VerticalBox"), widget.WidgetTree)
            widget.WidgetTree.RootWidget = box
            widget:AddToViewport(zOrder or 50)
            return { widget = widget, box = box, tree = widget.WidgetTree, name = name }
        end)
    end

    local function child(parent, kind, className)
        return safe("child", function()
            local c = StaticConstructObject(class(className), parent.tree)
            parent.box:AddChild(c)
            return { widget = c, box = c, tree = parent.tree, kind = kind }
        end)
    end

    function self.addBox(parent, kind) return child(parent, kind, "/Script/UMG.VerticalBox") end

    function self.addText(parent, text, style)
        local h = child(parent, "text", "/Script/UMG.TextBlock")
        if h then safe("text", function() h.widget:SetText(FText(text)); h.widget.Font.Size = FONT[style] or 16 end) end
        return h
    end

    function self.addBar(parent, fraction, state)
        local h = child(parent, "bar", "/Script/UMG.ProgressBar")
        if h then self.setBar(h, fraction, state) end
        return h
    end

    function self.setText(h, text) if h then safe("setText", function() h.widget:SetText(FText(text)) end) end end
    function self.setBar(h, fraction, state)
        if h then safe("setBar", function()
            h.widget:SetPercent(fraction)
            h.widget:SetFillColorAndOpacity(COLORS[state] or COLORS.active)
        end) end
    end
    -- ESlateVisibility: 0 Visible, 1 Collapsed, 2 Hidden
    function self.setVisible(h, v) if h then safe("setVisible", function() h.widget:SetVisibility(v and 0 or 1) end) end end
    function self.clear(h) if h then safe("clear", function() h.box:ClearChildren() end) end end
    return self
end

return Umg
