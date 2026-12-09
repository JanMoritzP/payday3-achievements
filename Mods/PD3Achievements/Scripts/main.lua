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

Core.init{
    savePath = modDir .. "save.lua",
    definitions = {
        (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")), (require("achievements.weapons")), (require("achievements.throwables")),
        -- require("achievements.example"),  -- demo of requires/excludes/meta mechanics
    },
}
Derived.start()
Hooks.install(HookDefs.defs, UE, LoopAsync, 5000, 600000)

-- Keybinds (adjust; verify no clash with PD3 defaults).
RegisterKeyBind(Key.F7, function() Menu.toggle() end)                -- open achievement menu
RegisterKeyBind(Key.F8, function() Hud.show() end)                   -- debug: show tracked panel
-- Debug: F9 fakes a kill so progress/tracking can be tested without hooks.
RegisterKeyBind(Key.F9, function() Hooks.simulate("enemy.killed", { headshot = true }) end)

-- Phase 2 tools (see game/hookdefs.lua for the workflow)
RegisterKeyBind(Key.F10, function() Discover.scan(UE, HookDefs.keywords, modDir .. "discovery.txt") end)
local tracing = false
RegisterKeyBind(Key.F11, function()
    tracing = not tracing
    if tracing then Discover.startTrace(UE, HookDefs.keywords)
    else Discover.stopTrace(UE, modDir .. "trace.txt") end
end)
RegisterKeyBind(Key.F6, function() for _, l in ipairs(Hooks.report(HookDefs.defs)) do UE.log(l) end end)

-- TODO(phase 4): hook the real tab-menu open/close -> Hud.show()/Hud.hide().
Core.Events.on("achievement.completed", function(p)
    print("[PD3Ach] Achievement unlocked: " .. p.id)  -- TODO toast widget
    Core.saveIfDirty()
end)
Core.Events.on("tracker.changed", function() Core.saveIfDirty() end)

-- Autosave every 30s (UE4SS: LoopAsync runs in ms on a worker thread).
LoopAsync(30000, function() Core.saveIfDirty(); return false end)
