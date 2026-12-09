local Events, Hooks, Discover, Derived = require("core.events"), require("game.hooks"), require("game.discover"), require("game.derived")
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end
local function fakeUE(objects, loadedPaths)
    local ue = { hooks = {}, files = {}, logs = {}, t = 0 }
    ue.log = function(m) ue.logs[#ue.logs + 1] = m end
    ue.unwrap = function(p) return type(p) == "table" and p.v or p end
    ue.registerHook = function(path, pre, post)
        if not loadedPaths[path] then error("function not found: " .. path) end
        ue.hooks[path] = { pre = pre, post = post }
        ue.nextId = (ue.nextId or 0) + 1
        return ue.nextId, ue.nextId + 1000
    end
    ue.unregistered = {}
    ue.unregisterHook = function(path, a, b) ue.unregistered[#ue.unregistered + 1] = path end
    ue.forEachObject = function(fn) for _, o in ipairs(objects) do fn(o) end end
    ue.writeFile = function(p, t) ue.files[p] = t; return true end
    ue.now = function() ue.t = ue.t + 1; return ue.t end
    return ue
end

-- resolver: hook succeeds only once the class is "loaded"; extract nil suppresses; errors don't crash
local loaded = {}
local ue = fakeUE({}, loaded)
local defs = { { event = "enemy.killed", candidates = {
    { path = "/Script/X.Health:OnDeath", extract = function(self, killer) if killer == "local" then return { headshot = true } end end },
    { path = "/Script/X.Old:Died", extract = function() return {} end } } },
  { event = "heist.completed", candidates = {} } }
Hooks.reset(); Events.reset()
check(Hooks.tryInstall(defs, ue) == 0 and #Hooks.pending == 2, "nothing hooked before class loads")
loaded["/Script/X.Health:OnDeath"] = true
check(Hooks.tryInstall(defs, ue) == 1 and #Hooks.pending == 1, "late hook resolves, fallback still pending")
check(Hooks.tryInstall(defs, ue) == 0, "no double hooking")
local got = {}
Events.on("enemy.killed", function(p) got[#got + 1] = p end)
ue.hooks["/Script/X.Health:OnDeath"].post({ v = "self" }, { v = "bot" })
check(#got == 0, "extract nil -> no event (non-local killer)")
ue.hooks["/Script/X.Health:OnDeath"].post({ v = "self" }, { v = "local" })
check(#got == 1 and got[1].headshot, "extract payload emitted with unwrapped params")
defs[1].candidates[1].extract = function() error("boom") end
Hooks.reset(); Hooks.tryInstall(defs, ue)
ue.hooks["/Script/X.Health:OnDeath"].post({ v = "s" })
check(#got == 1, "throwing extract is contained")
local rep = table.concat(Hooks.report(defs), "\n")
check(rep:find("enemy.killed%s+OK") and rep:find("heist.completed%s+UNMAPPED"), "report states")
-- install retries via loopAsync until resolved
Hooks.reset(); loaded["/Script/X.Old:Died"] = nil
local loopFn; local ticks = 0
Hooks.install(defs, ue, function(ms, f) loopFn = f end, 1000, 5000)
check(loopFn ~= nil, "retry loop scheduled while pending")
loaded["/Script/X.Old:Died"] = true
check(loopFn() == true, "loop stops once everything is hooked")

-- discovery
check(Discover.pathFromFullName("Function /Script/A.B:C") == "/Script/A.B:C", "path parse")
check(Discover.pathFromFullName("Class /Script/A.B") == nil, "non-function ignored")
local objs = { "Function /Script/Starbreeze.Health:OnDeath", "Function /Script/Engine.Actor:Destroy",
  "Function /Script/Engine.Pawn:KillMe", "Class /Script/Starbreeze.Health", "Function /Script/Game.Mission:OnHeistComplete",
  "Function /Script/Game.Mission:Tick" }
local ue2 = fakeUE(objs, { ["/Script/Starbreeze.Health:OnDeath"] = true, ["/Script/Game.Mission:OnHeistComplete"] = true })
check(Discover.scan(ue2, { "Death", "Heist", "Kill" }, "d.txt") == 2, "scan finds 2, filters engine noise")
check(ue2.files["d.txt"]:find("OnHeistComplete") and not ue2.files["d.txt"]:find("KillMe"), "output content")
check(Discover.startTrace(ue2, { "Death", "Heist" }) == 2, "trace hooks keyword matches")
ue2.hooks["/Script/Game.Mission:OnHeistComplete"].pre({ v = "selfobj" }, { v = 7 }, { v = "x" })
ue2.hooks["/Script/Starbreeze.Health:OnDeath"].pre({}); ue2.hooks["/Script/Starbreeze.Health:OnDeath"].pre({})
check(#ue2.unregistered == 0, "hooks stay until stop")
check(Discover.stopTrace(ue2, "t.txt") == 2 and ue2.files["t.txt"]:find("2 calls"), "trace summary")
check(#ue2.unregistered == 2, "stop removes the trace hooks")
check(ue2.files["t.txt"]:find("a1=number:7") and ue2.files["t.txt"]:find("a2=string:x"), "trace records argument values")

-- periodic flush happens from inside the hook callback (no other thread), and the hooked list is written up front
do
    local ue5 = fakeUE({}, { ["/Script/A.B:C"] = true })
    Discover.FLUSH_EVERY = 5
    Discover.startTrace(ue5, {}, { "/Script/A.B:C" }, "live.txt", "hooked.txt")
    check(ue5.files["hooked.txt"] and ue5.files["hooked.txt"]:find("A.B:C"), "hooked list written at start")
    check(ue5.files["live.txt"] == nil, "nothing flushed before first call")
    ue5.hooks["/Script/A.B:C"].pre({ v = "s" })
    check(ue5.files["live.txt"] and ue5.files["live.txt"]:find("trace still running"), "first call flushes while running")
    ue5.files["live.txt"] = nil; ue5.t = ue5.t + 1
    ue5.hooks["/Script/A.B:C"].pre({ v = "s" })
    check(ue5.files["live.txt"] == nil, "flush is rate limited")
    ue5.t = ue5.t + 10
    ue5.hooks["/Script/A.B:C"].pre({ v = "s" })
    check(ue5.files["live.txt"] ~= nil, "flushes again after the interval")
    Discover.stopTrace(ue5)
    check(not ue5.files["live.txt"]:find("still running"), "final file marks the trace as finished")
end

-- probes: always hooked (uncapped, even if noisy), failures reported, EXCLUDE only applies to keyword matches
local objs3 = { "Function /Script/Starbreeze.SBZCheatManager:KillAllAI", "Function /Script/Starbreeze.SBZCharacter:Multicast_OnKill",
  "Function /Game/UI/HUD:UpdateCooldownValue_Kill", "Function /Script/Starbreeze.X:OnHeistDone" }
local loaded3 = { ["/Script/Starbreeze.SBZCharacter:Multicast_OnKill"] = true, ["/Script/Starbreeze.X:OnHeistDone"] = true,
  ["/Script/Starbreeze.SBZCheatManager:KillAllAI"] = true }
local ue3 = fakeUE(objs3, loaded3)
local n3 = Discover.startTrace(ue3, { "Kill", "Heist" }, { "/Script/Starbreeze.SBZCheatManager:KillAllAI", "/Script/Nope.Missing:Fn" })
check(n3 == 3, "probe (cheat manager, explicitly requested) + 2 keyword hits; got " .. n3)
check(ue3.hooks["/Script/Starbreeze.SBZCheatManager:KillAllAI"] ~= nil, "excluded names still hooked when listed as a probe")
check(ue3.hooks["/Game/UI/HUD:UpdateCooldownValue_Kill"] == nil, "spammy keyword match skipped")
Discover.stopTrace(ue3, "t3.txt")
check(ue3.files["t3.txt"]:find("COULD NOT BE HOOKED") and ue3.files["t3.txt"]:find("Nope.Missing"), "unhookable probes listed")

-- class dump
local ue4 = fakeUE({ "Function /Script/Starbreeze.SBZPlayerState:Multicast_OnKill", "Function /Script/Starbreeze.SBZPlayerState:GetX",
  "Function /Script/Starbreeze.SBZOther:Foo", "Class /Script/Starbreeze.SBZPlayerState" }, {})
check(Discover.classDump(ue4, { "PlayerState" }, "c.txt") == 1, "class dump matches one class")
check(ue4.files["c.txt"]:find("## /Script/Starbreeze.SBZPlayerState") and ue4.files["c.txt"]:find("  Multicast_OnKill") and not ue4.files["c.txt"]:find("Foo"), "class dump content")

-- derived kill streak
E = Events; E.reset(); Derived.reset()
local clock = 0; Derived.start(function() return clock end)
local best = 0; E.on("kill.streak", function(p) best = p.streak end)
for _ = 1, 3 do clock = clock + 1; E.emit("enemy.killed", {}) end
clock = clock + 20; E.emit("enemy.killed", {})
check(best == 1, "streak resets after window")
print(fails == 0 and "hooks tests passed" or (fails .. " hooks failures"))
return fails == 0
