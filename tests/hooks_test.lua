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
    end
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
check(Discover.startTrace(ue2, { "Death", "Heist" }) == 2, "trace hooks matches")
ue2.hooks["/Script/Game.Mission:OnHeistComplete"].pre({})
ue2.hooks["/Script/Starbreeze.Health:OnDeath"].pre({}); ue2.hooks["/Script/Starbreeze.Health:OnDeath"].pre({})
check(Discover.stopTrace(ue2, "t.txt") == 2 and ue2.files["t.txt"]:find("2 calls"), "trace summary")

-- derived kill streak
E = Events; E.reset(); Derived.reset()
local clock = 0; Derived.start(function() return clock end)
local best = 0; E.on("kill.streak", function(p) best = p.streak end)
for _ = 1, 3 do clock = clock + 1; E.emit("enemy.killed", {}) end
clock = clock + 20; E.emit("enemy.killed", {})
check(best == 1, "streak resets after window")
print(fails == 0 and "hooks tests passed" or (fails .. " hooks failures"))
return fails == 0
