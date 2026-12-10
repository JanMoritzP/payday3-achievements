-- PD3Achievements entry point (UE4SS Lua mod).
local modDir = debug.getinfo(1, "S").source:match("@?(.*[/\\])Scripts[/\\]") or "./"
package.path = modDir .. "Scripts/?.lua;" .. modDir .. "Scripts/?/init.lua;" .. package.path

local Core   = require("core")
local Hooks  = require("game.hooks")
local UE     = require("game.ue")
local HookDefs = require("game.hookdefs")
local Discover = require("game.discover")
local Derived  = require("game.derived")
local Menu   = require("ui.menu")
local Hud    = require("ui.hud")
local Toast  = require("ui.toast")
local Umg    = require("ui.umg")
local GT     = require("game.gamethread")
local HookLog = require("game.hooklog")
local Collect = require("game.collect")
local Catalog = require("game.catalog")

Core.init{
    savePath = modDir .. "save.lua",
    textsPath = modDir .. "texts.lua",   -- custom achievement names / descriptions (tools/text_editor.html)
    definitions = {
        (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")), (require("achievements.weapons")), (require("achievements.throwables")), (require("achievements.tasks")), (require("achievements.modifiers")),
        -- require("achievements.example"),  -- demo of requires/meta mechanics
    },
}
-- Extensions from other mods: scan now and a few more times (other mods may load after us).
local modsDir, ownName = modDir:gsub("[^/\\]+[/\\]$", ""), modDir:match("([^/\\]+)[/\\]$")
local scans = 0
-- Extensions (other mods) get the event reference and the same hook resolver (api.events(), api.hook(def)).
Core.Extensions.game = {
    events = require("game.events").export,
    hook = function(def) HookDefs.defs[#HookDefs.defs + 1] = def; Hooks.install(HookDefs.defs, UE, LoopAsync, 5000, 600000) end,
}
local function scan() Core.Extensions.scan(modDir, modsDir, ownName) end
scan()
LoopAsync(10000, function() scans = scans + 1; scan(); return scans >= 6 end)
-- Events sent by other mods from their own Lua state (sdk/PD3AchClient.lua), polled 4x per second.
LoopAsync(250, function()
    local get = GetSharedVariable or (ModRef and function(k) return ModRef:GetSharedVariable(k) end)
    if get then pcall(Core.Extensions.pollMailbox, get) end
    return false
end)

-- UI: real UMG widgets (ui/umg.lua). All widget work runs on the GAME thread via game/gamethread.lua; key presses only
-- change state. Set USE_WIDGETS = false to fall back to console output (UE4SS.log) if widgets misbehave.
local USE_WIDGETS = true
local umg
if USE_WIDGETS then
    Umg.traceTo(modDir .. "ui_trace.txt")   -- crash breadcrumbs for the first menu builds
    umg = Umg.new()
    Menu.backend, Hud.backend = umg, umg
end
-- Every level change (intro -> main menu -> heist -> ...) destroys our widgets. Drop them BEFORE the old level
-- goes away and pause UI work until the new level is up; touching a destroyed widget crashed the game.
local function dropUi(why)
    GT.pause()
    if umg then pcall(umg.dropAll) end
    Hud.reset(); Menu.reset(); Menu.open = false
    print("[PD3Ach] UI dropped (" .. why .. ")")
end
local okPre = pcall(RegisterLoadMapPreHook, function() dropUi("level loading") end)
local okPost = pcall(RegisterLoadMapPostHook, function() GT.resume(2.0) end)
if not (okPre and okPost) then print("[PD3Ach] LoadMap hooks unavailable: relying on widget validity checks only") end
HookLog.init(HookDefs.defs, modDir .. "hooks_seen.lua")
-- Live game knowledge for the DEBUG tab and the wiki (game/collect.lua); send collected.lua for the next round of work.
Collect.signature, Collect.context = UE.signature, HookDefs.context
Collect.init(modDir .. "collected.lua")
Discover.sink = Collect   -- F3 traces and the F10 catalogue feed the same file
Toast.start()
GT.every(function() Hud.update() end)
GT.every(function() Menu.update() end)   -- separate: a HUD error must never stop the menu
GT.start()

-- Startup popup: proves the UI works and shows the debug state at a glance.
local function statusPopup(title)
    local hooked = #Hooks.registered
    local total = HookLog.total
    Toast.notify("status", title, string.format("%d achievements   hooks installed %d / %d   collected %d / %d",
        #Core.Registry.list(), hooked, total, HookLog.count(), total), total > 0 and HookLog.count() / total or 0, 8)
end

Derived.start()
Hooks.install(HookDefs.defs, UE, LoopAsync, 5000, 600000)
statusPopup("PD3 Achievements loaded")
-- The mod starts in the main menu, where the heist classes are not loaded yet, so most hooks wait. The LoopAsync retry
-- above did NOT pick them up in-game (log of the 7f9d1f9 session), so also retry when a level starts: ClientRestart is
-- an engine function (always loaded) that runs on the game thread whenever the local player spawns into a map.
pcall(function()
    RegisterHook("/Script/Engine.PlayerController:ClientRestart", function()
        pcall(Hooks.retry, HookDefs.defs, UE, "level start")
        -- the player (re)spawned: rebuild our widgets cleanly, then show the status popup
        dropUi("player spawned")
        GT.resume(1.0)
        pcall(statusPopup, "PD3 Achievements")
        pcall(GT.pump)
    end)
end)

-- Keybinds (adjust; verify no clash with PD3 defaults).
RegisterKeyBind(Key.F7, function() Menu.toggle(); print("[PD3Ach] " .. GT.status()) end)               -- open achievement menu
RegisterKeyBind(Key.F8, function() if Hud.visible then Hud.hide() else Hud.show() end end)  -- debug: toggle tracked panel (later: bind to tab menu)
-- Filter, paging and tracking are buttons inside the menu (mouse).
-- Debug: F9 fakes a kill so progress/tracking can be tested without hooks.
RegisterKeyBind(Key.F9, function() Hooks.simulate("enemy.killed", { headshot = true }) end)

-- Phase 2 tools (see game/hookdefs.lua for the workflow)
RegisterKeyBind(Key.F2, function() Discover.scan(UE, HookDefs.keywords, modDir .. "discovery.txt") end)
local tracing = false
RegisterKeyBind(Key.F3, function()
    tracing = not tracing
    if tracing then Discover.startTrace(UE, HookDefs.traceKeywords and HookDefs.keywords or {}, HookDefs.probes, modDir .. "trace.txt", modDir .. "trace_hooked.txt")
    else Discover.stopTrace(UE, modDir .. "trace.txt") end
end)
-- F10: catalogue recorder. Hooks every game network event / notification and counts what fires (DEBUG > Catalogue).
RegisterKeyBind(Key.F10, function()
    local ok, err = pcall(Catalog.toggle, UE, modDir .. "catalog.txt", modDir .. "catalog_hooked.txt")
    if not ok then print("[PD3Ach] catalogue failed: " .. tostring(err)) end
    Collect.save()
end)
RegisterKeyBind(Key.F4, function() Discover.classDump(UE, HookDefs.classPatterns, modDir .. "classes.txt") end)
-- Ctrl+2: widget discovery (UMG classes, WBP_* screens, fonts, live widgets) -> widgets.txt
RegisterKeyBind(Key.TWO, { ModifierKey.CONTROL }, function()
    local ok, err = pcall(function() require("game.widgets").dump(UE, modDir .. "widgets.txt") end)
    if not ok then UE.log("widget dump failed: " .. tostring(err)) end
end)
-- Ctrl+1: arm the player inspector; it runs on the game thread when you next fire your weapon -> player.txt
RegisterKeyBind(Key.ONE, { ModifierKey.CONTROL }, function()
    local ok, err = pcall(function() require("game.inspect").arm(UE, modDir .. "player.txt") end)
    if not ok then UE.log("player inspect failed: " .. tostring(err)) end
end)
-- Ctrl+3: widget tree of the tab-menu overlay (open the tab menu first) -> overlay.txt
RegisterKeyBind(Key.THREE, { ModifierKey.CONTROL }, function()
    local ok, err = pcall(function() require("game.inspect").overlay(UE, modDir .. "overlay.txt") end)
    if not ok then UE.log("overlay inspect failed: " .. tostring(err)) end
end)
RegisterKeyBind(Key.F6, function()   -- retry pending hooks now (works from the key thread, like the F3 trace) + report
    Hooks.retry(HookDefs.defs, UE, "F6")
    for _, l in ipairs(Hooks.report(HookDefs.defs)) do UE.log(l) end
    for _, p in ipairs(Hooks.pending) do UE.log("  pending " .. p.path .. ": " .. p.err) end
    statusPopup("Hook status")
end)

-- TODO(phase 4): hook the real tab-menu open/close -> Hud.show()/Hud.hide().
Core.Events.on("achievement.completed", function(p)
    print("[PD3Ach] Achievement unlocked: " .. p.id)  -- the popup itself comes from ui/toast.lua
    Core.saveIfDirty()
end)
Core.Events.on("tracker.changed", function() Core.saveIfDirty() end)

-- Autosave every 30s (UE4SS: LoopAsync runs in ms on a worker thread).
LoopAsync(30000, function() Core.saveIfDirty(); HookLog.save(); Collect.save(); return false end)
Core.Events.on("hook.collected", function(p)
    print(string.format("[PD3Ach] hook collected: %s (%s) %d/%d", p.event, p.path, p.count, p.total))
end)
