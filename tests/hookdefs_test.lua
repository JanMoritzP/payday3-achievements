-- game/hookdefs.lua extractors against fake game objects, built from what the 2026-12-14 recordings showed.
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end
local H = require("game.hookdefs")
local Weapons = require("achievements.weapons")

local function obj(full, props)
    local o = props or {}
    o.GetFullName = function() return full end
    o.IsValid = function() return true end
    return o
end
-- local player: controller -> pawn -> player state
local ps = obj("BP_PlayerState_C /Game/Maps/Bust.Bust:PersistentLevel.BP_PlayerState_C_1")
local pawn = obj("CH_Chains_C /Game/Maps/Bust.Bust:PersistentLevel.CH_Chains_C_1", { PlayerState = ps })
local ctrl = obj("BP_PlayerController_C /Game/Maps/Bust.Bust:PersistentLevel.BP_PlayerController_C_1",
    { Pawn = pawn, IsLocalController = function() return true end })
local other = obj("BP_PlayerState_C /Game/Maps/Bust.Bust:PersistentLevel.BP_PlayerState_C_2")
local gs = obj("BP_HeistGameState_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.BP_HeistGameState_C_1",
    { GetDifficultyIdx = function() return 2 end, CurrentHeistState = 0 })
FindAllOf = function(c) if c == "BP_PlayerController_C" or c == "PlayerController" then return { ctrl } end; if c == "BP_PlayerState_C" then return { ps } end end
FindFirstOf = function(c) if c == "SBZMissionState" or c == "GameStateBase" then return gs end end

local function def(event, i)
    for _, d in ipairs(H.defs) do if d.event == event then return d.candidates[i or 1] end end
end

-- weapons: every player weapon class of the class list maps to a weapon in weapons.lua
for tail, id in pairs(H.WEAPON_BY_CLASS) do check(Weapons.CAT[id] ~= nil, "weapon class " .. tail .. " -> unknown id " .. id) end
local id, tail, ovk, kind = H.weaponFromClass("BP_RangedWeapon_OVK_ARGES_C")
check(id == "m135_arges" and ovk == true and kind == "gun", "OVK_ class is an Overkill weapon")
id, tail, ovk = H.weaponFromClass("BP_RangedWeapon_AssaultRifle_NWB9_C")
check(id == "northwest_b9" and ovk == false, "NWB9 -> Northwest B-9")
check(H.weaponFromClass("BP_RangedWeapon_SMG_Heavy_AI_C") == nil, "AI weapons ignored")
id, tail, ovk, kind = H.weaponFromClass("BP_Throwable_FragGrenade_C")
check(id == "frag_grenade" and kind == "throwable", "frag grenade is a throwable")
id, tail, ovk, kind = H.weaponFromClass("BP_MeleeWeapon_OVK_ThePunch_C")
check(id == "sociopath" and ovk and kind == "melee", "OVK_ThePunch is the Sociopath (wiki internal name The_Punch)")
check(H.weaponFromClass("BP_RangedWeapon_Pistol_Yates_C") == "russell_jb9", "Yates is the Russell JB-9")
id, tail, ovk = H.weaponFromClass("BP_RangedWeapon_Special_Bessy_C")
check(id == "bessy" and ovk == true, "Bessy is an Overkill weapon")
check(select(2, H.classify("CH_Tower_C")) == "tower" and select(2, H.classify("CH_Techie_C")) == "tower", "Tower = Techie")

-- heisters are never enemies
for _, cn in ipairs({ "CH_Star_C", "CH_Fool_C", "CH_Empress_C", "CH_CrewAI_Chains_C", "CH_Wolf_C" }) do
    check(H.classify(cn) == "player", cn .. " is a player")
end
check(select(2, H.classify("CH_SWAT_AR_HEAVY_C")) == "heavy" and select(2, H.classify("CH_Grenadier_C")) == "grenadier", "enemy types")
check(H.classify("CH_Civilian_Murk_QRWorker_male_01_C") == "civilian", "civilian")

-- kill attribution: damage with DamageCauser -> enemy.killed with that weapon
H.newMission()
local victim = obj("CH_SWAT_AR_C /Game/Maps/Bust.Bust:PersistentLevel.CH_SWAT_AR_C_7")
local gun = obj("BP_RangedWeapon_Pistol_Stryk7_C /Game/Maps/Bust.Bust:PersistentLevel.BP_RangedWeapon_Pistol_Stryk7_C_1")
local bullet = obj("SBZBulletDamageType /Script/Starbreeze.Default__SBZBulletDamageType")
def("damage.dealt", 1).extract(victim, victim, 50, ctrl, nil, nil, "Head", nil, bullet, gun)
local k = def("enemy.killed").extract(victim)
check(k and k.weapon == "stryk7" and k.weaponCat == "pistol" and k.headshot, "kill credited to the Stryk 7 (DamageCauser)")
local v2 = obj("CH_SWAT_SMG_C /Game/Maps/Bust.Bust:PersistentLevel.CH_SWAT_SMG_C_8")
local nade = obj("BP_Throwable_FragGrenade_C /Game/Maps/Bust.Bust:PersistentLevel.BP_Throwable_FragGrenade_C_3")
def("damage.dealt", 2).extract(v2, v2, 500, ctrl, nil, nil, nil, obj("DT_Throwable_FragGrenade_C x"), nade)
k = def("enemy.killed").extract(v2)
check(k and k.weapon == "frag_grenade" and k.throwable and k.explosive and k.weaponCat == "throwable", "grenade kill")

-- loot: value and bag type, whichever order the hook passes them in
local bagType = obj("SBZBagType /Game/Prototype/Blueprints/Bags/DA_RareMinerals.DA_RareMinerals")
local l = def("loot.secured").extract(obj("WBP_HUD_SecureInformation_C x"), 135441, bagType)
check(l and l.value == 135441 and l.bag == "DA_RareMinerals", "loot value + bag (number first)")
l = def("loot.secured").extract(obj("WBP_HUD_SecureInformation_C x"), bagType, 2000)
check(l and l.value == 2000 and l.bag == "DA_RareMinerals", "loot value + bag (object first)")
check(def("loot.secured").extract(obj("W x"), 0, obj("SBZBagType /Game/X/DA_OverkillWeaponBagType.DA_OverkillWeaponBagType")) == nil,
    "Overkill weapon drop is not loot")

-- mission result: the second call of the same mission is ignored; the heist state makes Party Powder loud
local res = { MissionResult = 1, MissionTime = 600.0, bAllCiviliansAlive = true, ForEachProperty = function() end }
gs.CurrentHeistState = 3
local r1 = def("heist.completed").extract(gs, res)
local r2 = def("heist.completed").extract(gs, res)
check(r1 and r1.heist == "party_powder" and r1.stealth == false and r1.difficulty == "veryhard", "first result: loud from the heist state")
check(r2 == nil, "second MissionResult of the same mission ignored")
check(r1.partial == nil and r1.loot == 137441, "whole mission, loot summed")
-- mod started mid-heist: partial
H.Ctx.partial, H.Ctx.resultFor = true, nil
gs.CurrentHeistState = 0
r1 = def("heist.completed").extract(gs, res)
check(r1 and r1.partial == true and r1.stealth == true, "partial run flagged")

-- downs: only the local player's
H.newMission()
local mySet = obj("SBZPlayerAttributeSet a1", { GetOwningActor = function() return ps end })
local theirSet = obj("SBZPlayerAttributeSet a2", { GetOwningActor = function() return other end })
check(def("player.downed").extract(theirSet, 1) == nil, "teammate down not counted")
check(def("player.downed").extract(mySet, 1) ~= nil and H.Ctx.downs == 1, "own down counted")

-- game stats
local st = def("stat.incremented").extract(ps, "zip-tie", 1)
check(st and st.code == "zip-tie" and st.amount == 1, "stat code")
check(def("stat.incremented").extract(other, "zip-tie", 1) == nil, "another player's stat ignored")

-- achievements: partial runs never give "without X" achievements
local Core = require("core")
Core.Events.reset(); Core.Progress.reset(); Core.Tracker.reset(); Core.Registry.reset()
Core.init{ definitions = { (require("achievements.heists")), (require("achievements.modifiers")), (require("achievements.stats")) } }
local E = Core.Events
E.emit("heist.completed", { heist = "party_powder", difficulty = "veryhard", stealth = true, downs = 0, kills = 0, civKills = 0, partial = true })
local function done(id) return select(3, Core.Progress.get(id)) end
check(not done("flawless_party_powder") and not done("pacifist_party_powder") and not done("stealth_party_powder")
    and not done("mod_no_civ_1"), "partial run: no Flawless / Pacifist / Ghost / modifiers")
check(done("clear_party_powder_veryhard"), "partial run still counts as a clear")
E.emit("stat.incremented", { code = "slide-distance", amount = 10000 })
check(Core.Progress.get("stat_slide_1") == 100, "slide distance counted in metres")

print(fails == 0 and "hookdefs tests passed" or (fails .. " hookdefs failures"))
return fails == 0
