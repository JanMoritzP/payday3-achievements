-- In-game overlay: (1) tracked achievements with progress bars while the tab menu is held,
-- (2) progress popups for any achievement. Call Hud.update() ~4x per second.
local VM     = require("ui.viewmodel")
local Render = require("ui.render")
local Toast  = require("ui.toast")

local Hud = { visible = false, backend = nil, _tab = nil, _toast = nil, _tabState = {}, _toastState = {}, _lastSig = nil }

function Hud.show() Hud.visible = true; Hud.update(true) end
function Hud.hide() Hud.visible = false; Hud.update(true) end

local function sig(rows)  -- cheap change detection so we don't touch widgets when nothing changed
    local t = {}
    for _, r in ipairs(rows) do t[#t + 1] = r.id .. ":" .. r.value .. ":" .. (r.kind or "") end
    return table.concat(t, "|")
end

function Hud.update(force, now)
    local b = Hud.backend
    local tracked = Hud.visible and VM.hud() or {}
    local toasts = Toast.active(now)
    local s = tostring(Hud.visible) .. sig(tracked) .. "#" .. sig(toasts)
    if not force and s == Hud._lastSig then return end
    Hud._lastSig = s
    if not b then  -- console fallback
        for _, r in ipairs(tracked) do print(string.format("[PD3Ach] TRACKED %-28s %s %s", r.name, r.barText or "", r.text)) end
        for _, r in ipairs(toasts) do print(string.format("[PD3Ach] POPUP   %-28s %s %s", r.name, r.barText or "", r.text)) end
        return
    end
    Hud._tab   = Hud._tab   or b.root("hud_tracked")
    Hud._toast = Hud._toast or b.root("hud_toasts")
    b.setVisible(Hud._tab, Hud.visible)
    Render.hud(b, Hud._tab, Hud._tabState, tracked)
    Render.toasts(b, Hud._toast, Hud._toastState, toasts)
end

return Hud
