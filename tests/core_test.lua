local Core = require("core")
local E, P, T, R = Core.Events, Core.Progress, Core.Tracker, Core.Registry
local VM = require("ui.viewmodel")
local Storage = require("core.storage")
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end

local function fresh()
    E.reset(); P.reset(); T.reset(); R.reset()
    Core.init{ definitions = { (require("achievements.example")) } }
end

fresh()
-- all achievements collect progress, tracked or not
E.emit("enemy.killed", { headshot = true })
E.emit("enemy.killed", { headshot = false })
check(P.get("kills_100") == 2, "kills counted untracked")
check(P.get("headshots_50") == 1, "filter works")
-- max mode
E.emit("kill.streak", { streak = 4 }); E.emit("kill.streak", { streak = 2 })
check(P.get("kill_streak_10") == 4, "max mode keeps highest")
-- tracker limit
check(T.track("kills_100") and T.track("headshots_50") and T.track("heists_5"), "track 3")
local ok, why = T.track("cash_1m")
check(not ok and why == "full", "4th rejected")
check(#VM.hud() == 3, "hud shows 3")
-- completion auto-untracks, frees a slot
for _ = 1, 5 do E.emit("heist.completed", {}) end
check(select(3, P.get("heists_5")), "heist completed")
check(not T.isTracked("heists_5"), "completed untracked")
check(T.track("cash_1m"), "slot freed")
check(not T.track("heists_5"), "cannot track completed")
-- persistence round trip
local state = Storage.decode(Storage.encode({ progress = P.export(), tracked = T.export() }))
fresh(); P.import(state.progress); T.import(state.tracked)
check(P.get("kills_100") == 2 and T.isTracked("cash_1m"), "save/load")
check(VM.menu("completed").completed == 1, "viewmodel counts")

-- chains / blocking ---------------------------------------------------------
fresh()
check(P.status("kills_500") == "locked", "tier II locked initially")
for _ = 1, 50 do E.emit("enemy.killed", {}) end
check(P.get("kills_500") == 0, "locked default collects nothing")
check(T.track("kills_500"), "locked can be tracked")
for _ = 1, 50 do E.emit("enemy.killed", {}) end       -- completes kills_100
check(P.status("kills_500") == "active", "tier II unlocked")
for _ = 1, 10 do E.emit("enemy.killed", {}) end
check(P.get("kills_500") == 10, "tier II counts only after unlock (got " .. tostring(P.get("kills_500")) .. ")")
-- cumulative tier banks progress while locked and completes on unlock
fresh()
for _ = 1, 30 do E.emit("heist.completed", { stealth = true }) end -- heists_5 done at 5, heists_25 done at 25
check(select(3, P.get("heists_25")), "cumulative tier completed")
fresh()
local unlocked = false
E.on("achievement.unlocked", function(p) if p.id == "heists_25" then unlocked = true end end)
for _ = 1, 5 do E.emit("heist.completed", { stealth = false }) end
check(P.get("heists_25") == 5 and unlocked, "banked progress carries over on unlock")
-- exclusion: stealth blocks loud and vice versa
fresh()
T.track("loud_5")
local blockedEv
E.on("achievement.blocked", function(p) blockedEv = p end)
for _ = 1, 3 do E.emit("heist.completed", { stealth = false }) end
check(P.get("loud_5") == 3, "loud progresses")
for _ = 1, 5 do E.emit("heist.completed", { stealth = true }) end
check(P.status("stealth_5") == "completed", "ghost done")
check(P.status("loud_5") == "blocked" and blockedEv and blockedEv.id == "loud_5", "loud blocked by ghost")
check(not T.isTracked("loud_5"), "blocked untracked")
check(({T.track("loud_5")})[2] == "blocked", "cannot track blocked")
local v = P.get("loud_5")
E.emit("heist.completed", { stealth = false })
check(P.get("loud_5") == v, "blocked collects nothing")
check(VM.menu("blocked").categories[1].rows[1].note ~= nil, "viewmodel explains block")
-- blocked propagates through requires; invalid definitions rejected
R.reset()
R.define{ id = "a", name = "a", goal = 1, event = "x", excludes = { "b" } }
R.define{ id = "b", name = "b", goal = 1, event = "x" }
R.define{ id = "c", name = "c", goal = 1, event = "x", requires = { "b" } }
check(R.finalize(), "valid defs")
P.reset(); P.import({ a = { value = 1, completed = true } })
check(P.status("b") == "blocked" and P.status("c") == "blocked", "block propagates to dependents")
R.reset()
R.define{ id = "a", name = "a", goal = 1, event = "x", requires = { "b" } }
R.define{ id = "b", name = "b", goal = 1, event = "x", requires = { "a" } }
check(not R.finalize(), "cycle rejected")
R.reset()
R.define{ id = "a", name = "a", goal = 1, event = "x", requires = { "ghost" } }
check(not R.finalize(), "unknown id rejected")

print(fails == 0 and "all tests passed" or (fails .. " failures"))
return fails == 0
