local Core = require("core")
local E, P, T, R = Core.Events, Core.Progress, Core.Tracker, Core.Registry
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end
E.reset(); P.reset(); T.reset(); R.reset()
Core.init{ definitions = { (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")), (require("achievements.weapons")), (require("achievements.throwables")) } }
local n = #R.list()
print("achievements defined: " .. n)
check(n > 150, "plenty of content")

-- 100 kills completes tier 1; tier 2 (250) banks progress meanwhile and completes at 250
for _ = 1, 100 do E.emit("enemy.killed", { headshot = false }) end
check(P.status("kills_1") == "completed" and P.status("kills_2") == "active", "kill tier 1 done, tier 2 unlocked")
check(P.get("kills_2") == 100, "tier 2 counted from the start")
for _ = 1, 150 do E.emit("enemy.killed", { headshot = false }) end
check(P.status("kills_2") == "completed", "tier 2 at 250")
-- clear on Overkill only completes that difficulty
E.emit("heist.completed", { heist = "dirty_ice", difficulty = "overkill", stealth = true, solo = false, downs = 0 })
check(P.status("clear_dirty_ice_overkill") == "completed" and P.status("clear_dirty_ice_normal") == "active", "difficulty specific")
check(P.status("stealth_dirty_ice") == "completed" and P.status("flawless_dirty_ice") == "completed", "stealth + flawless")
check(P.status("solo_dirty_ice") == "active" and P.status("stealth_road_rage") == "active", "no leakage")
-- meta: all heists on a difficulty
for _, h in ipairs({ "no_rest_for_the_wicked","road_rage","dirty_ice","rock_the_cradle","under_the_surphaze","gold_and_sharke","99_boxes","touch_the_sky" }) do
    E.emit("heist.completed", { heist = h, difficulty = "normal", stealth = false, downs = 2 })
end
check(P.status("all_normal") == "completed", "all normal meta")
check(P.status("all_overkill") == "active" and P.get("all_overkill") == 1, "overkill meta counts 1")
-- headshot filter, streak max
E.emit("enemy.killed", { headshot = true }); E.emit("kill.streak", { streak = 12 })
check(P.get("headshots_1") == 1, "headshot filter")
check(P.status("streak_1") == "completed" and P.status("streak_2") == "completed" and P.status("streak_3") == "active", "streak chain resolves from one 12-streak")
E.emit("loot.secured", { value = 150000 })
check(P.status("cash_1") == "completed", "cash tier")
for _ = 1, 100 do E.emit("enemy.killed", { weapon = "car4" }) end
check(P.status("weapon_car4") == "completed" and P.status("weapon_ku59") == "active", "per-weapon kills")
check(P.get("weapon_all") == 1, "arsenal meta counts")
for _ = 1, 100 do E.emit("enemy.killed", { weapon = "frag_grenade" }) end
check(P.status("throwable_frag_grenade") == "completed", "frag kills")
E.emit("throwable.affected", { throwable = "flashbang", count = 4 })
check(P.get("throwable_flashbang") == 4 and P.get("throwable_all") == 1, "flashbang counts per enemy, meta counts")
for _ = 1, 20 do E.emit("enemy.killed", { weapon = "smoke_grenade" }) end
check(P.status("throwable_smoke_grenade_kills20") == "completed", "smoke 20 kills")
for _ = 1, 20 do E.emit("enemy.killed", { weapon = "shock_grenade" }) end
check(P.status("throwable_shock_grenade_kills20") == "completed" and P.get("throwable_shock_grenade") == 20, "shock 20 done, 100 tier counts from start")
print(fails == 0 and "content tests passed" or (fails .. " content failures"))
return fails == 0
