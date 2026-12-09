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
print(fails == 0 and "all tests passed" or (fails .. " failures"))
return fails == 0
