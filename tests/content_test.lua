local Core = require("core")
local E, P, T, R = Core.Events, Core.Progress, Core.Tracker, Core.Registry
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end
E.reset(); P.reset(); T.reset(); R.reset()
Core.init{ definitions = { (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")), (require("achievements.weapons")), (require("achievements.throwables")), (require("achievements.tasks")), (require("achievements.modifiers")), (require("achievements.stats")) } }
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
check(P.status("clear_dirty_ice_overkill") == "completed" and P.status("clear_dirty_ice_normal") == "completed", "overkill counts for lower difficulties")
E.emit("heist.completed", { heist = "road_rage", difficulty = "hard", stealth = false, downs = 1 })
check(P.status("clear_road_rage_hard") == "completed" and P.status("clear_road_rage_veryhard") == "active", "difficulty or above")
check(P.status("stealth_dirty_ice") == "completed" and P.status("flawless_dirty_ice") == "completed", "stealth + flawless")
check(P.status("loud_dirty_ice") == "active" and P.status("stealth_road_rage") == "active", "no leakage")
-- heist-specific: bags of a type on that heist (across runs), haul in one run, fast clear
for _ = 1, 9 do E.emit("loot.secured", { heist = "cook_off", bag = "BP_LootBag_BurntMeth_C", value = 0 }) end
E.emit("loot.secured", { heist = "party_powder", bag = "BP_LootBag_BurntMeth_C", value = 0 })
check(P.get("special_cook_off_burnt") == 9, "burnt meth counts only on cook off")
E.emit("loot.secured", { heist = "cook_off", bag = "BP_LootBag_BurntMeth_C", value = 0 })
check(P.status("special_cook_off_burnt") == "completed", "10 burnt meth bags")
E.emit("heist.completed", { heist = "dirty_ice", difficulty = "normal", stealth = true, downs = 0, duration = 95, bags = 3 })
check(P.status("special_dirty_ice_smash") == "completed", "dirty ice under 120 s")
E.emit("heist.completed", { heist = "99_boxes", difficulty = "hard", stealth = true, downs = 0, duration = 900, bags = 8 })
check(P.status("special_99_boxes_haul") == "completed", "8 bags in one run on hard")
-- meta: all heists on a difficulty
for _, h in ipairs(require("achievements.heists").HEISTS) do
    E.emit("heist.completed", { heist = h.id, difficulty = "normal", stealth = false, downs = 2 })
end
check(#require("achievements.heists").HEISTS == 22, "all 22 heists")
check(require("achievements.heists").heistForMap("JewelryStore") == "dirty_ice" and require("achievements.heists").heistForMap("cargodocks") == "99_boxes", "map folders")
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
check(Core.Registry.get("throwable_smoke_grenade_kills20") == nil, "no smoke grenade kills (it deals no damage)")
check(Core.Registry.get("melee_kills_1") == nil, "no melee kill ladder (melee does not kill)")
for _ = 1, 10 do E.emit("enemy.killed", { enemyType = "sniper", weaponCat = "marksman" }) end
check(P.status("counter_sniper_1") == "completed" and P.get("special_kills_1") == 10, "counter-sniper + special kills")
E.emit("enemy.killed", { enemyType = "guard" })
check(P.get("special_kills_1") == 10, "guards are not specials")
for _ = 1, 20 do E.emit("enemy.killed", { weapon = "shock_grenade" }) end
check(P.status("throwable_shock_grenade_kills20") == "completed" and P.get("throwable_shock_grenade") == 20, "shock 20 done, 100 tier counts from start")
-- heist tasks
E.emit("interaction.completed", { kind = "drill", class = "BP_Drill_C" })
check(P.status("drills_1") == "completed" and P.status("hacks_1") ~= "completed", "drill fix counts only for drills")
E.emit("interaction.completed", { kind = "other", class = "BP_Whatever_C" })
check(P.get("drills_2") == 1, "other interactions ignored")
for _, k in ipairs({ "hack", "pager", "lockpick", "safe", "trade" }) do E.emit("interaction.completed", { kind = k }) end
check(P.status("hacks_1") == "completed" and P.status("pagers_1") == "completed" and P.status("lockpicks_1") == "completed"
    and P.status("safes_1") == "completed" and P.status("trades_1") == "completed", "each task kind")
E.emit("door.shot", { door = "BP_Door_C" })
check(P.status("doors_shot_1") == "completed", "door shot")
for _ = 1, 10 do E.emit("enemy.killed", { overkill = true }) end
check(P.status("overkill_kills_1") == "completed", "overkill kills")
-- run modifiers (heist.completed run facts)
local function run(extra)
    local p = { heist = "dirty_ice", difficulty = "hard", stealth = false, downs = 1, kills = 5, civKills = 0, weaponCats = "pistol",
                overkillUsed = false, explosiveUsed = false, trades = 0, teamShots = 40, bagsCarried = 0, maxBagCarry = 0 }
    for k, v in pairs(extra or {}) do p[k] = v end
    E.emit("heist.completed", p)
end
run({ weaponCats = "pistol,ar" })
check(P.status("mod_pistol_1") ~= "completed", "pistol+ar is not pistol only")
run({ weaponCats = "" })
check(P.status("mod_pistol_1") ~= "completed", "no kills is not pistol only")
run({ weaponCats = "pistol,revolver" })
check(P.status("mod_pistol_1") == "completed" and P.status("mod_shotgun_1") ~= "completed", "pistol only")
check(P.status("mod_no_overkill_1") == "completed" and P.status("mod_no_explosives_1") == "completed" and P.status("mod_no_trade_1") == "completed", "loud no-x modifiers")
check(P.status("mod_hot_potato_1") ~= "completed", "hot potato needs a carried bag")
run({ bagsCarried = 3, maxBagCarry = 9.5 })
check(P.status("mod_hot_potato_1") == "completed", "hot potato")
check(P.status("mod_skills_40") ~= "completed" and P.status("skills40_dirty_ice") ~= "completed", "skill points unknown: nothing")
run({ difficulty = "overkill", skillPoints = 15 })
check(P.status("mod_skills_20") == "completed" and P.status("mod_skills_10") ~= "completed" and P.status("skills20_dirty_ice") == "completed", "skill tiers")
check(P.get("mod_pistol_all") == 1, "distinct heists: dirty ice once")
run({ heist = "cook_off" }); run({ heist = "cook_off" })
check(P.get("mod_pistol_all") == 2, "distinct heists: cook off once")
run({ heist = "touch_the_sky", kills = 0, civKills = 0, weaponCats = "" })
check(P.status("pacifist_touch_the_sky") == "completed" and P.status("pacifist_dirty_ice") ~= "completed", "pacifist")
-- kills by weapon type, stealth guards, multi kills, Mason
for _ = 1, 10 do E.emit("enemy.killed", { weaponCat = "shotgun", enemyType = "guard", loud = false }) end
check(P.status("wtype_shotgun_1") == "completed" and P.status("wtype_ar_1") ~= "completed" and P.status("silent_guards_1") == "completed", "weapon type + silent guards")
local Derived = require("game.derived")
local clock = 0
Derived.reset(); Derived.start(function() return clock end)
E.emit("enemy.killed", { explosive = true, time = 100.0 }); E.emit("enemy.killed", { explosive = true, time = 100.1 })
E.emit("enemy.killed", { explosive = true, time = 100.2 }); E.emit("enemy.killed", { explosive = false, time = 105 })
check(P.get("double_kills_1") == 1 and P.status("grenade_multi_1") == "completed" and P.status("grenade_multi_2") ~= "completed", "multi kills")
E.emit("enemy.killed", { enemyType = "mason", heist = "touch_the_sky" })
check(P.status("special_touch_the_sky_mason") == "completed", "kill Mason")
print(fails == 0 and "content tests passed" or (fails .. " content failures"))
return fails == 0
