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
local Files   = require("game.files")

-- Everything collected goes to data/ (see game/files.lua): files of this session carry its start time in their name.
Files.init(modDir)
Files.mirrorPrint(Collect.redact)   -- data/log_<time>.txt: every log line of this session, ids removed
print("[PD3Ach] data folder: " .. Files.dir)

-- ===== F7 menu key: registered FIRST =====
-- 2026-12-14: after two UE4SS mod restarts mid-heist (Ctrl+R) F7 did nothing and the log has no "menu open requested"
-- line at all, i.e. the key callback never ran. Two defences:
--   1. the key binds are registered before any other start-up work, each on its own (an error further down can no
--      longer leave the mod without its menu key);
--   2. a fallback on the game thread asks the engine itself whether F7 was just pressed (PlayerController:
--      WasInputKeyJustPressed), so the menu opens even when UE4SS's key bind is lost. Both may fire for the same press:
--      toggles within 0.4 s count once.
local lastToggle = -1e9
local function toggleMenu(src)
    local now = os.clock()
    if now - lastToggle < 0.4 then return end
    lastToggle = now
    Menu.toggle()
    print("[PD3Ach] " .. GT.status() .. " (" .. src .. ")")
end
local function bindKey(key, mods, fn, label)
    local ok, err
    if mods then ok, err = pcall(RegisterKeyBind, key, mods, fn) else ok, err = pcall(RegisterKeyBind, key, fn) end
    if not ok then print("[PD3Ach] key bind " .. label .. " FAILED: " .. tostring(err)) end
    return ok
end
local f7ok = bindKey(Key.F7, nil, function() toggleMenu("F7") end, "F7")
bindKey(Key.F8, nil, function() if Hud.visible then Hud.hide() else Hud.show() end end, "F8")   -- tracked panel
print("[PD3Ach] key binds: F7 menu " .. (f7ok and "ok" or "FAILED") .. " (+ game-thread F7 fallback)")

Core.init{
    savePath = modDir .. "save.lua",
    textsPath = modDir .. "texts.lua",   -- custom achievement names / descriptions (tools/text_editor.html)
    definitions = {
        (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")), (require("achievements.weapons")), (require("achievements.throwables")), (require("achievements.tasks")), (require("achievements.modifiers")), (require("achievements.stats")),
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
    Umg.traceTo(Files.session("ui_trace", ".txt"))   -- crash breadcrumbs for the first menu builds
    umg = Umg.new()
    Menu.backend, Hud.backend = umg, umg
end
-- Every level change (intro -> main menu -> heist -> ...) destroys our widgets. Drop them BEFORE the old level
-- goes away and pause UI work until the new level is up; touching a destroyed widget crashed the game.
local function dropUi(why, levelLoad)
    if levelLoad then
        pcall(Collect.endHeist, "level load")   -- leaving the heist (or restarting it): close its file
        pcall(HookDefs.newMission)              -- the next level is a new mission, seen from its start
        pcall(Derived.reset)
    end
    pcall(Collect.saveAll)   -- quiet moment: nothing collected is lost if the load crashes
    GT.pause()
    if umg then pcall(umg.dropAll) end
    Hud.reset(); Menu.reset(); Menu.open = false
    print("[PD3Ach] UI dropped (" .. why .. ")")
end
local okPre = pcall(RegisterLoadMapPreHook, function() dropUi("level loading", true) end)
local okPost = pcall(RegisterLoadMapPostHook, function() GT.resume(2.0) end)
if not (okPre and okPost) then print("[PD3Ach] LoadMap hooks unavailable: relying on widget validity checks only") end
HookLog.init(HookDefs.defs, modDir .. "hooks_seen.lua")
-- Live game knowledge for the DEBUG tab and the wiki (game/collect.lua). Runs by itself; send the data/ folder.
Collect.signature, Collect.context = UE.signature, HookDefs.context
do  -- an older version kept collected.lua next to the mod: carry it over once
    local merged = Files.path("collected.lua")
    local f = io.open(merged, "r")
    if f then f:close() else
        local old = io.open(modDir .. "collected.lua", "r")
        if old then
            local text = old:read("*a"); old:close()
            if text and #text > 0 then require("core.storage").writeFile(merged, text) end
        end
    end
    Collect.init(merged, Files.session("session"))
end
-- One file per heist played: data/heist_<heist>_<start time>.lua (opened when the heist is detected, closed when you
-- leave it). Recording only runs inside heists, so there is nothing to start or stop by hand.
-- File names: an unknown map is "map:<folder>" and ':' is not allowed in Windows file names (the Turbid Station
-- recording of 2026-12-14 ended up as an empty file "heist_map" with the data in an alternate stream): keep [%w_-].
Collect.heistPath = function(heist)
    return Files.path("heist_" .. tostring(heist):gsub("[^%w_%-]", "_") .. "_" .. os.date("%Y-%m-%d_%H-%M-%S") .. ".lua")
end
Collect.onHeistEnded = function(meta)
    print(string.format("[PD3Ach] heist %s ended (%s, %ss): saved %s", tostring(meta.heist), tostring(meta.result),
        tostring(meta.duration or "?"), tostring(Collect.lastHeistFile)))
end
Discover.sink = Collect   -- F3 traces and the catalogue feed the same files
-- Automatic catalogue (game/catalog.lua): hooks the game's network events by itself, with crash protection.
Catalog.init(Files.path("state.lua"))
Collect.onNewMission = function(heist)   -- once per heist: which blueprint classes it loads
    print("[PD3Ach] heist " .. tostring(heist) .. " started: recording to " .. tostring(Collect.heistFile))
    GT.later(function()
        local ok, err = pcall(Catalog.scanClasses, UE, heist, Files.path("classes_" .. tostring(heist):gsub("[^%w_%-]", "_") .. ".txt"))
        if not ok then print("[PD3Ach] class list failed: " .. tostring(err)) end
    end)
end
-- Saves run on the game thread (where everything is recorded): session file every minute, merged file every 5.
local lastSession, lastMerged = os.clock(), os.clock()
GT.every(function()
    local now = os.clock()
    if now - lastSession >= 60 then lastSession = now; Collect.saveSession() end
    if now - lastMerged >= 300 then lastMerged = now; Collect.save() end
end)
Core.Events.on("heist.completed", function(p) pcall(Collect.heistCompleted, p); GT.later(Collect.saveAll) end)
Toast.start()
GT.every(function() Hud.update() end)
GT.every(function() Menu.update() end)   -- separate: a HUD error must never stop the menu
-- F7 fallback (see the top of this file): the engine's own key state, polled on the game thread.
do
    local pc, nextFind, fails, keyArg = nil, 0, 0, nil
    GT.every(function()
        if fails >= 5 then return end
        local now = os.clock()
        local valid = false
        if pc then local ok, v = pcall(function() return pc:IsValid() end); valid = ok and v end
        if not valid then
            if now < nextFind then return end
            nextFind = now + 2
            pc = nil   -- a host has every player's controller: take the local one
            local ok, list = pcall(FindAllOf, "PlayerController")
            for _, c in ipairs(ok and type(list) == "table" and list or {}) do
                local okL, l = pcall(function() return c:IsLocalController() end)
                if okL and l == true then pc = c; break end
            end
            if not pc then return end
        end
        keyArg = keyArg or { KeyName = FName("F7") }
        local ok, pressed = pcall(function() return pc:WasInputKeyJustPressed(keyArg) end)
        if not ok then
            fails = fails + 1
            if fails >= 5 then print("[PD3Ach] F7 fallback off (WasInputKeyJustPressed failed: " .. tostring(pressed) .. ")") end
            return
        end
        if pressed == true then toggleMenu("F7 engine") end
    end)
end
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
-- Start the catalogue a little after startup (the mod's own hooks first).
do
    local waited = 0
    LoopAsync(1000, function()
        waited = waited + 1
        if waited < 15 then return false end
        local ok, err = pcall(Catalog.start, UE, GT.later, LoopAsync, Files.session("functions", ".txt"))
        if not ok then print("[PD3Ach] catalogue start failed: " .. tostring(err)) end
        return true
    end)
end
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
-- F7 / F8 are registered at the top of this file (before anything that could fail).
-- Filter, paging and tracking are buttons inside the menu (mouse).
-- Debug: F9 fakes a kill so progress/tracking can be tested without hooks.
RegisterKeyBind(Key.F9, function() Hooks.simulate("enemy.killed", { headshot = true }) end)

-- Phase 2 tools (see game/hookdefs.lua for the workflow)
RegisterKeyBind(Key.F2, function() Discover.scan(UE, HookDefs.keywords, Files.session("discovery", ".txt")) end)
local tracing = false
RegisterKeyBind(Key.F3, function()
    tracing = not tracing
    if tracing then Discover.startTrace(UE, HookDefs.traceKeywords and HookDefs.keywords or {}, HookDefs.probes, Files.session("trace", ".txt"), Files.session("trace_hooked", ".txt"))
    else Discover.stopTrace(UE); Collect.saveAll() end
end)
-- Ctrl+F10: pause / resume the automatic catalogue (it records by itself; this is only an off switch).
-- Not plain F10: UE4SS's console mod uses it, and opening the console must not pause recording.
RegisterKeyBind(Key.F10, { ModifierKey.CONTROL }, function()
    local ok, err = pcall(Catalog.toggle)
    if not ok then print("[PD3Ach] catalogue failed: " .. tostring(err)) end
end)
RegisterKeyBind(Key.F4, function() Discover.classDump(UE, HookDefs.classPatterns, Files.session("classdump", ".txt")) end)
-- Ctrl+2: widget discovery (UMG classes, WBP_* screens, fonts, live widgets) -> widgets.txt
RegisterKeyBind(Key.TWO, { ModifierKey.CONTROL }, function()
    local ok, err = pcall(function() require("game.widgets").dump(UE, Files.session("widgets", ".txt")) end)
    if not ok then UE.log("widget dump failed: " .. tostring(err)) end
end)
-- Ctrl+1: arm the player inspector; it runs on the game thread when you next fire your weapon -> player.txt
RegisterKeyBind(Key.ONE, { ModifierKey.CONTROL }, function()
    local ok, err = pcall(function() require("game.inspect").arm(UE, Files.session("player", ".txt")) end)
    if not ok then UE.log("player inspect failed: " .. tostring(err)) end
end)
-- Ctrl+3: widget tree of the tab-menu overlay (open the tab menu first) -> overlay.txt
RegisterKeyBind(Key.THREE, { ModifierKey.CONTROL }, function()
    local ok, err = pcall(function() require("game.inspect").overlay(UE, Files.session("overlay", ".txt")) end)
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
LoopAsync(30000, function() Core.saveIfDirty(); HookLog.save(); return false end)
Core.Events.on("hook.collected", function(p)
    print(string.format("[PD3Ach] hook collected: %s (%s) %d/%d", p.event, p.path, p.count, p.total))
end)
