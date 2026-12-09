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

Core.init{
    savePath = modDir .. "save.lua",
    definitions = {
        (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")), (require("achievements.weapons")), (require("achievements.throwables")),
        -- require("achievements.example"),  -- demo of requires/excludes/meta mechanics
    },
}
-- Extensions from other mods: scan now and a few more times (other mods may load after us).
local modsDir, ownName = modDir:gsub("[^/\\]+[/\\]$", ""), modDir:match("([^/\\]+)[/\\]$")
local scans = 0
local function scan() Core.Extensions.scan(modDir, modsDir, ownName) end
scan()
LoopAsync(10000, function() scans = scans + 1; scan(); return scans >= 6 end)
-- Events sent by other mods from their own Lua state (sdk/PD3AchClient.lua), polled 4x per second.
LoopAsync(250, function()
    local get = GetSharedVariable or (ModRef and function(k) return ModRef:GetSharedVariable(k) end)
    if get then pcall(Core.Extensions.pollMailbox, get) end
    return false
end)

-- UI backend. Set USE_WIDGETS = false to fall back to console output if the (unverified) UMG code misbehaves.
local USE_WIDGETS = false   -- unverified UMG code: keep OFF during discovery sessions (a crash on a key press was suspected)
if USE_WIDGETS then
    local ok, UEHelpers = pcall(require, "UEHelpers")
    local getOuter = function() return ok and UEHelpers.GetPlayerController() or nil end
    local umg = Umg.new(getOuter, 50)
    Menu.backend, Hud.backend = umg, umg
end
Toast.start()
-- The community PD3 UE5 setup disables UE4SS's engine-tick hook (HookEngineTick = 0). ExecuteInGameThread may then
-- never run. If widgets/popups never update, set USE_GAME_THREAD = false (calls from the LoopAsync thread instead).
local USE_GAME_THREAD = true
LoopAsync(250, function()
    if USE_GAME_THREAD then ExecuteInGameThread(function() Hud.update() end) else Hud.update() end
    return false
end)

Derived.start()
Hooks.install(HookDefs.defs, UE, LoopAsync, 5000, 600000)
-- The mod starts in the main menu, where the heist classes are not loaded yet, so most hooks wait. The LoopAsync retry
-- above did NOT pick them up in-game (log of the 7f9d1f9 session), so also retry when a level starts: ClientRestart is
-- an engine function (always loaded) that runs on the game thread whenever the local player spawns into a map.
pcall(function()
    RegisterHook("/Script/Engine.PlayerController:ClientRestart", function()
        pcall(Hooks.retry, HookDefs.defs, UE, "level start")
    end)
end)

-- Keybinds (adjust; verify no clash with PD3 defaults).
RegisterKeyBind(Key.F7, function() Menu.toggle() end)                -- open achievement menu
RegisterKeyBind(Key.F8, function() if Hud.visible then Hud.hide() else Hud.show() end end)  -- debug: toggle tracked panel (later: bind to tab menu)
RegisterKeyBind(Key.F5, function() Menu.nextFilter() end)            -- cycle menu filter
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
end)

-- TODO(phase 4): hook the real tab-menu open/close -> Hud.show()/Hud.hide().
Core.Events.on("achievement.completed", function(p)
    print("[PD3Ach] Achievement unlocked: " .. p.id)  -- TODO toast widget
    Core.saveIfDirty()
end)
Core.Events.on("tracker.changed", function() Core.saveIfDirty() end)

-- Autosave every 30s (UE4SS: LoopAsync runs in ms on a worker thread).
LoopAsync(30000, function() Core.saveIfDirty(); return false end)
