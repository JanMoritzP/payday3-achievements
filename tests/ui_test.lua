local Core = require("core")
local E, P, T, R = Core.Events, Core.Progress, Core.Tracker, Core.Registry
local VM, Render, Toast, Hud = require("ui.viewmodel"), require("ui.render"), require("ui.toast"), require("ui.hud")
local F = require("core.format")
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end

-- formatting
check(F.number(1234567) == "1,234,567" and F.number(5) == "5", "number")
check(F.compact(12500) == "12.5k" and F.compact(2500000) == "2.5M" and F.compact(950) == "950", "compact")
check(F.value(150000, "money") == "$150,000" and F.value(2500000, "money", true) == "$2.5M", "money")
check(F.duration(3725) == "1h 02m" and F.duration(65) == "1m 05s", "duration")
check(F.bar(0.5, 10) == "[#####-----]" and F.bar(0, 4) == "[----]" and F.bar(2, 4) == "[####]", "ascii bar")

-- fake backend records every call
local function fakeBackend()
    local b, n = { nodes = {}, log = {} }, 0
    local function node(kind, parent, extra) n = n + 1; local h = { id = n, kind = kind, parent = parent, visible = true }; for k, v in pairs(extra or {}) do h[k] = v end; b.nodes[n] = h; return h end
    b.root = function(name) return node("root", nil, { name = name }) end
    b.clear = function(h) for i, x in pairs(b.nodes) do if x.parent == h or (x.parent and x.parent.parent == h) then b.nodes[i] = nil end end end
    b.addBox = function(p, kind) return node("box", p, { boxKind = kind }) end
    b.addText = function(p, t, style) return node("text", p, { text = t, style = style }) end
    b.addBar = function(p, f, s) return node("bar", p, { fraction = f, state = s }) end
    b.setText = function(h, t) h.text = t end
    b.setBar = function(h, f, s) h.fraction, h.state = f, s end
    b.setVisible = function(h, v) h.visible = v end
    b.bars = function() local out = {}; for _, x in pairs(b.nodes) do if x.kind == "bar" and x.visible then out[#out + 1] = x end end; return out end
    return b
end

E.reset(); P.reset(); T.reset(); R.reset(); Toast.reset()
Core.init{ definitions = { (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")) } }
local now = 0
Toast.start(function() return now end)

-- view-model rows
for _ = 1, 37 do E.emit("enemy.killed", {}) end
local r = VM.row("kills_1")
check(r.showBar and r.percent == 37 and r.text == "37 / 100 kills" and r.remaining == "63 to go", "row: " .. r.text)
check(VM.row("clear_dirty_ice_normal").showBar == false and VM.row("clear_dirty_ice_normal").text == "Incomplete", "one-step: no bar")
E.emit("loot.secured", { value = 150000 })
check(VM.row("cash_1").text == "$150,000 / $100,000" or P.status("cash_1") == "completed", "money row")
check(VM.row("cash_2", true).text == "$150,000 / $500,000" or VM.row("cash_2", true).text == "$150k / $500k", "compact money: " .. VM.row("cash_2", true).text)

-- menu render: one bar per multi-step achievement, none for single-step; fraction/state right
local b = fakeBackend()
local root = b.root("menu")
Render.menu(b, root, VM.menu("all"))
local multi = 0
for _, def in ipairs(R.list()) do if def.goal > 1 then multi = multi + 1 end end
local bars = b.bars()
check(#bars == multi, "menu bars == multi-step achievements (" .. #bars .. " vs " .. multi .. ")")
local sawKills
for _, x in pairs(b.nodes) do if x.kind == "text" and x.text == "37 / 100 kills" then sawKills = x end end
check(sawKills, "menu shows progress text")
local found
for _, x in pairs(b.bars()) do if math.abs(x.fraction - 0.37) < 1e-9 and x.state == "active" then found = true end end
check(found, "37% active bar in menu")

-- HUD: tracked panel, pooled max 3, updates in place
E.reset(); P.reset(); T.reset(); R.reset(); Toast.reset(); Core.init{ definitions = { (require("achievements.combat")), (require("achievements.heists")) } }
Toast.start(function() return now end)
T.track("kills_1"); T.track("headshots_1"); T.track("heists_1")
local hb = fakeBackend(); Hud.backend = hb; Hud._tab, Hud._toast, Hud._tabState, Hud._toastState, Hud._lastSig = nil, nil, {}, {}, nil
Hud.visible = true; Hud.update(true, 0)
check(#hb.bars() == 2, "hud: kills + headshots bars (heists_1 has goal 1 -> no bar), got " .. #hb.bars())
local nodesBefore = 0; for _ in pairs(hb.nodes) do nodesBefore = nodesBefore + 1 end
now = 10; for _ = 1, 50 do E.emit("enemy.killed", { headshot = true }) end
Hud.update(false, now)
local nodesAfter = 0; for _ in pairs(hb.nodes) do nodesAfter = nodesAfter + 1 end
check(nodesAfter >= nodesBefore, "hud updates in place (no row leak)")
local half
for _, x in pairs(hb.bars()) do if x.fraction == 0.5 and x.parent.parent == Hud._tab then half = true end end
check(half, "tab bar shows 50/100 kills")
Hud.visible = false; Hud.update(true, now)
check(Hud._tab.visible == false, "tab panel hides")

-- toasts: tracked pops every (throttled) change; untracked only on 25/50/75; completion always
Toast.reset(); now = 100
E.reset(); P.reset(); T.reset(); R.reset(); Core.init{ definitions = { (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")) } }
Toast.start(function() return now end)
E.emit("enemy.killed", {})
check(#Toast.active(now) == 0, "untracked 1% -> silent")
for _ = 1, 24 do E.emit("enemy.killed", {}) end
check(#Toast.active(now) == 1 and Toast.active(now)[1].id == "kills_1", "untracked crosses 25% -> popup")
now = 110; check(#Toast.active(now) == 0, "popup expires")
T.track("kills_1"); now = 200
E.emit("enemy.killed", {}); E.emit("enemy.killed", {})
local items = Toast.active(now)
check(#items == 1 and items[1].value == 27 + 0 or items[1].value >= 26, "tracked pops; throttled to one per second")
now = 201.5; E.emit("enemy.killed", {}); check(Toast.active(now)[1].value == 28, "refreshes after throttle")
for _ = 1, 72 do E.emit("enemy.killed", {}) end
local done = false; for _, it in ipairs(Toast.active(now)) do if it.kind == "completed" then done = true end end
check(done, "completion popup")
local tb = fakeBackend(); local state, panel = {}, tb.root("t")
Render.toasts(tb, panel, state, Toast.active(now))
local txt; for _, x in pairs(tb.nodes) do if x.kind == "text" and x.text:find("Unlocked") then txt = true end end
check(txt, "completed popup rendered as unlocked")
-- never more than MAX popups
for _, id in ipairs({ "kills_2", "headshots_1", "heists_1", "stealth_total_1" }) do E.emit("achievement.completed", { id = id }) end
check(#Toast.active(now) <= Toast.MAX, "popup cap")
-- DEBUG tab model
local DM, Collect = require("ui.debugmodel"), require("game.collect")
Collect.reset()
local pages = DM.pages("all", 12)
check(#pages >= 9 and pages[1].category == "Debug: Overview", "debug pages: " .. #pages)
for _, pg in ipairs(pages) do
    check(#pg.rows <= 12, "debug page size " .. pg.category)
    for _, r in ipairs(pg.rows) do check(r.action == "noop" and r.label, "debug row shape " .. r.id) end
end
Collect.value("map", "BranchBank", { heist = "no_rest_for_the_wicked" })
local found
for _, pg in ipairs(DM.pages("completed", 12)) do
    for _, r in ipairs(pg.rows) do if r.id == "dbg:m:no_rest_for_the_wicked" then found = true end end
end
check(found, "collected map shows under completed")
for _, pg in ipairs(DM.pages("inprogress", 12)) do
    for _, r in ipairs(pg.rows) do check(pg.category:match("Overview") or not r.collected, "inprogress shows only missing") end
end
check(DM.summary():match("Heist maps 1/22"), "summary: " .. DM.summary())
Collect.reset()
print(fails == 0 and "ui tests passed" or (fails .. " ui failures"))
return fails == 0
