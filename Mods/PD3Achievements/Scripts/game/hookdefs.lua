-- Declarative mapping: game function -> mod event. THIS FILE is what phase 2 fills in from in-game discovery.
--
-- Entry:
--   event      mod event emitted (see achievements/*.lua: enemy.killed, heist.completed, loot.secured, ...)
--   candidates ordered list; ALL that resolve are hooked (game updates rename things, so keep fallbacks)
--       path    "/Script/<Module>.<Class>:<Function>"  (exactly as `discover` prints it)
--       when    "post" (default, after the game ran the function) or "pre"
--       extract function(self, ...) -> payload table | nil.  nil = do not emit (e.g. not the local player).
--               Params are already unwrapped. Must not throw (it is pcall'd; errors are logged).
--
-- Status: NO candidates verified yet. Workflow to fill them in:
--   1. In game press F2 (scan) -> Mods/PD3Achievements/discovery.txt lists candidate functions per keyword.
--   2. Press F3 to start tracing those, do the thing (kill an enemy, finish a heist...), press F3 again:
--      trace.txt shows which functions fired, how often and with which argument types.
--   3. Copy the right path into `candidates` below and write `extract`.
local H = {}
local Collect = require("game.collect")

-- ===== helpers used by the extractors (all defensive: any failure just means "no payload") =====
local function log(m) print("[PD3Ach] " .. tostring(m)) end
local function fullName(o)
    if o == nil then return nil end
    local ok, n = pcall(function() return o:GetFullName() end)
    return ok and type(n) == "string" and n or nil
end
local function className(o) local n = fullName(o); return n and n:match("^(%S+)") or nil end
local function call(o, fn, ...)
    local args = { ... }
    local ok, v = pcall(function() return o[fn](o, table.unpack(args)) end)
    if ok then return v end
end
local function num(v)
    if type(v) == "userdata" then
        local ok, g = pcall(function() return v:get() end)
        if ok then v = g end
    end
    if type(v) == "number" then return v end
    if type(v) == "string" then return tonumber((v:gsub("[^%d%.]", ""))) end
    if v ~= nil then
        local ok, s = pcall(function() return v:ToString() end)
        if ok and type(s) == "string" then return tonumber((s:gsub("[^%d%.]", ""))) end
    end
end

local function str(v)   -- FString / FName / FText parameter -> Lua string (nil if unreadable)
    if type(v) == "string" then return v end
    if v == nil then return nil end
    for _, m in ipairs({ "ToString", "get" }) do
        local ok, s = pcall(function() return v[m](v) end)
        if ok and type(s) == "string" then return s end
        if ok and type(s) == "userdata" then
            local ok2, s2 = pcall(function() return s:ToString() end)
            if ok2 and type(s2) == "string" then return s2 end
        end
    end
end
H.str = str

-- Per-mission state (reset by H.newMission: every level load and after the mission result).
-- partial = true: the mod (re)started while a mission was already running (UE4SS hot reload, Ctrl+R): what happened
-- before is unknown, so "without X" achievements (Flawless, Pacifist, Ghost, ...) must not trust this run
-- (verified problem: a hot reload mid-heist reported Party Powder as stealth with 0 downs / 0 kills).
local Ctx = { loud = false, downs = 0, downedSeen = {}, killedSeen = {}, killedN = 0, lastHit = {}, hitN = 0, bags = 0, heist = nil,
              partial = true }
-- Run facts for the modifier achievements (achievements/modifiers.lua): what the local player did this mission.
local function resetRun()
    Ctx.civKills, Ctx.cats, Ctx.overkillUsed, Ctx.explosiveUsed, Ctx.trades = 0, {}, false, false, 0
    Ctx.teamShots, Ctx.bagsCarried, Ctx.maxCarry, Ctx.carryStart = 0, 0, 0, nil
end
resetRun()
H.Ctx = Ctx
local function resetMission()
    Ctx.loud, Ctx.downs, Ctx.downedSeen, Ctx.killedSeen, Ctx.killedN, Ctx.lastHit, Ctx.hitN = false, 0, {}, {}, 0, {}, 0
    Ctx.bags, Ctx.heist, Ctx.doorsShot, Ctx.loot = 0, nil, {}, 0
    resetRun()
end
-- A new level is loading (main.lua, LoadMap pre-hook): whatever comes next starts from scratch and is seen whole.
-- Without this, leaving a heist early carried its kills / downs / loud state into the next one.
function H.newMission()
    resetMission()
    Ctx.partial, Ctx.resultFor = false, nil
end

-- Verified from trace: the heist's map folder is in the game state's path (".../Maps/JewelryStore/..." = Dirty Ice).
-- Unknown folders fall back to the lower-cased folder name and are logged: tell me the mapping and I add it here.
-- All known folders (from the wiki's internal heist names) live in achievements/heists.lua (maps = {...}).
local Heists = require("achievements.heists")
local unknownMapLogged = {}
local function heistFromPath(full)
    local map = tostring(full or ""):match("/Maps/([^/%.]+)")
    if not map then return nil end
    local id = Heists.heistForMap(map)
    pcall(Collect.value, "map", map, { heist = id or "?" })
    if not id and not unknownMapLogged[map] then
        unknownMapLogged[map] = true
        log("unknown heist map folder '" .. map .. "' - add it to the heist's maps in achievements/heists.lua")
    end
    return id or map:lower()
end
-- Heist currently being played (for per-bag events), from the game state's path; cached for the mission.
local function currentHeist()
    if Ctx.heist then return Ctx.heist end
    for _, cls in ipairs({ "SBZMissionState", "GameStateBase" }) do
        local ok, gs = pcall(FindFirstOf, cls)
        if ok and gs then
            local h = heistFromPath(fullName(gs))
            if h then Ctx.heist = h; return h end
        end
    end
end
-- "ar,pistol": weapon types the local player killed with this mission (sorted, comma separated).
function H.catList(set)
    local l = {}
    for k in pairs(set or {}) do l[#l + 1] = k end
    table.sort(l)
    return table.concat(l, ",")
end
-- Skill points the local player has equipped. NO SOURCE KNOWN YET: returns nil, so skill-point achievements cannot
-- complete until a hook / property is found (DEBUG tab: heist.completed . skillPoints).
function H.skillPoints() return nil end
H.resetRun = resetRun

-- For game/collect.lua (wiki, mission timelines): heist id + map folder, looked up fresh (not cached), so leaving a
-- heist without a result (quit, restart) is noticed too. nil outside a heist map.
function H.context()
    for _, cls in ipairs({ "SBZMissionState", "GameStateBase" }) do
        local ok, gs = pcall(FindFirstOf, cls)
        if ok and gs then
            local okV, valid = pcall(function() return gs:IsValid() end)
            if okV and valid then
                local full = fullName(gs)
                local map = tostring(full or ""):match("/Maps/([^/%.]+)")
                if map then
                    local id = Heists.heistForMap(map)
                    if id then Ctx.heist = id end
                    return id or ("map:" .. map), map
                end
            end
        end
    end
end

-- Game time in seconds (GameState:GetServerWorldTimeSeconds, UNVERIFIED); falls back to os.clock.
local gameState
function H.now()
    local ok, valid = pcall(function() return gameState and gameState:IsValid() end)
    if not (ok and valid) then local okF, gs = pcall(FindFirstOf, "GameStateBase"); gameState = okF and gs or nil end
    if gameState then
        local okT, t = pcall(function() return gameState:GetServerWorldTimeSeconds() end)
        if okT and type(t) == "number" then return t end
    end
    return os.clock()
end

-- difficulty: GetDifficultyIdx() (0-based, UNVERIFIED order) -> id
local DIFF_BY_IDX = { [0] = "normal", [1] = "hard", [2] = "veryhard", [3] = "overkill" }

-- Playable heisters (a dead heister is not an enemy kill). Verified class names (data of 2026-12-14): CH_Chains,
-- CH_Dallas, CH_Hoxton, CH_Wolf, CH_Star, CH_Fool, CH_Empress (players) and CH_CrewAI_<name> (bots).
local HEISTERS = { Chains = 1, Dallas = 1, Hoxton = 1, Wolf = 1, Joy = 1, Pearl = 1, Sokol = 1, Rust = 1, Sydney = 1,
                   Bodhi = 1, Jacket = 1, Houston = 1, Dragan = 1, Clover = 1, Evan = 1, Scarface = 1, Ethan = 1,
                   Star = 1, Fool = 1, Empress = 1, CrewAI = 1, PlayerBase = 1, Player = 1 }
H.HEISTERS = HEISTERS
-- Enemy class -> type. Verified classes: CH_SecurityGuard, CH_Cop_Street, CH_ArmedCop, CH_SWAT_{AR,SMG,Shotgun}[_HEAVY],
-- CH_SWAT_SHIELD, CH_Sniper, CH_Taser, CH_Cloaker, CH_Dozer, CH_Grenadier, CH_Tower.
local SPECIAL = { { "sniper", "sniper" }, { "shield", "shield" }, { "taser", "taser" }, { "tazer", "taser" },
                  { "cloaker", "cloaker" }, { "dozer", "dozer" }, { "grenadier", "grenadier" }, { "tower", "tower" },
                  { "techie", "techie" } }

-- Class name like "CH_SecurityGuard_C" -> kind ("civilian" | "enemy" | "player") and enemyType.
local function classify(cn)
    local base = cn:match("^CH_(.-)_C$") or cn:match("^CH_(.+)$")
    if not base then return nil end
    local lower = base:lower()
    if lower:find("civilian") then return "civilian", "civilian" end
    if HEISTERS[base:match("^[^_]+")] then return "player", base end
    for _, s in ipairs(SPECIAL) do if lower:find(s[1]) then return "enemy", s[2] end end
    if lower:find("guard") then return "enemy", "guard" end
    if lower:find("armedcop") or lower:find("cop") then return "enemy", "cop" end
    if lower:find("swat") then return "enemy", lower:find("heavy") and "heavy" or "swat" end
    return "enemy", lower
end
H.classify = classify

-- Weapon: the local pawn's CurrentEquippable is e.g. "BP_RangedWeapon_Revolver_Bison_C" (verified in player dumps).
-- The part between "BP_RangedWeapon_" and "_C" is mapped to the ids in achievements/weapons.lua.
-- Unmapped classes are logged once ("unmapped weapon class ...") - add them here.
-- Class tails: every player weapon blueprint in the class list of 2026-12-14 (data/classes_party_powder.txt:
-- BP_RangedWeapon_* / CS_FireWeapon_* / BP_FireWeaponFeedback_*). "seen" = killed with it in a recorded heist.
-- "by elimination" = the only class left for that weapon's type: probable, not confirmed (check the DEBUG tab).
local WEAPON_BY_CLASS = {
    -- assault rifles
    AssaultRifle_CAR4 = "car4", AssaultRifle_NWB9 = "northwest_b9", AssaultRifle_VF7S = "vf7s",   -- CAR4, NWB9: seen
    AssaultRifle_KU59 = "ku59", AssaultRifle_Pilum = "pilum_mpar", AssaultRifle_RG5 = "adelig_rg5",   -- KU59: seen
    AssaultRifle_CHS3 = "chanit_s3",
    AssaultRifle_Julius = "skogskrigare_ag9",   -- by elimination (DLC "Primary002")
    -- dual
    Dual_Grimshot = "dual_grimshot", Dual_Outlaw = "dual_outlaw",
    -- LMGs
    LMG_PFLK = "zokas17", LMG_MX63 = "blyspruta_mx63",   -- PFLK verified (Zokas-17)
    -- marksman
    Marksman_R900S = "reinfeld900s", Marksman_Spearfish = "spearfish1895", Marksman_FIK22 = "fik22_tlr",
    Marksman_A114 = "sa_a144",
    Marksman_Osiris = "gila_lrr",   -- by elimination
    -- shotguns
    Shotgun_R880 = "reinfeld880", Shotgun_Mosconi12C = "mosconi12", Shotgun_FSA12 = "fsa12g",
    Shotgun_M7P = "m7_pursuivant", Shotgun_TAS12 = "tas12",   -- M7P: seen
    Shotgun_Pocket = "locomotive12g",   -- by elimination (secondary shotgun)
    -- SMGs
    SMG_PC9 = "fik_pc9", SMG_Commando = "ziv_commando", SMG_Compact7 = "sg_compact7", SMG_ATK7 = "atk7", SMG_WAR45 = "war45",
    -- pistols
    Pistol_S40 = "signature40", Pistol_T32 = "tribune32", Pistol_S403 = "signature403", Pistol_SPM11 = "sp_model11",   -- S40, S403: seen
    Pistol_Stryk7 = "stryk7", Pistol_GarstiniViper = "garstini_viper", Pistol_SE5 = "jackknife_se5",   -- Stryk7, Viper: seen
    Pistol_PD5 = "picchio_duro5",
    Pistol_Yates = "yates",   -- not on the wiki list used for weapons.lua: own entry, in-game name unknown
    -- revolvers (the Justicar is a revolver class but fires shells: weapons.lua keeps it a shotgun)
    Revolver_Bison = "sforza_bison", Revolver_Bullkick500 = "bullkick500", Revolver_Castigo44 = "castigo44",
    Revolver_Justicar = "justicar",   -- seen
    -- special
    Special_Bessy = "bessy",   -- not on the wiki list: own entry, in-game name unknown
    -- Overkill weapons (class tail starts with OVK_)
    OVK_Mamba = "marcom_mamba", OVK_M606 = "karl_alfred_m606", OVK_HET5 = "het5_red_fox", OVK_ARGES = "m135_arges",   -- HET5, ARGES: seen
    OVK_Saw = "ove9050",   -- by elimination (the saw)
    OVK_ThePunch = "the_punch",   -- melee Overkill weapon (BP_MeleeWeapon_OVK_ThePunch)
}
H.WEAPON_BY_CLASS = WEAPON_BY_CLASS
-- mappings that are probable but not confirmed (DEBUG tab: GUESS until a kill with them is recorded)
H.WEAPON_GUESS = { AssaultRifle_Julius = true, Marksman_Osiris = true, Shotgun_Pocket = true, OVK_Saw = true,
                   Throwable_SpringGrenade = true }
-- Throwables and Overkill projectiles: DamageCauser class (BP_ and _C stripped) -> id (achievements/throwables.lua,
-- weapons.lua). FragGrenade, ThrowableKnife: seen killing. The cops throw gas / flashbangs too: those never count
-- (only damage the local player instigated is attributed).
local THROWABLE_BY_CLASS = {
    Throwable_FragGrenade = "frag_grenade", Throwable_FragGrenade_Cluster = "frag_grenade",
    ThrowableKnife = "throwing_knife", ShockGrenade = "shock_grenade",
    Throwable_SmokeGrenade = "smoke_grenade", Throwable_Flashbang = "flashbang", Throwable_FlashBang_Cluster = "flashbang",
    Throwable_SpringGrenade = "studsgranat_s18",   -- by elimination ("studs" = bounce)
    PlayerGrenadeProjectile = "marcom_mamba", PlayerGrenadeProjectileCluster = "marcom_mamba",
}
H.THROWABLE_BY_CLASS = THROWABLE_BY_CLASS
-- Damage type name fragment -> Overkill weapon (explosions of Overkill weapons: HET5 area damage, M606 backblast)
local OVK_BY_DAMAGETYPE = { { "het5", "het5_red_fox" }, { "m606", "karl_alfred_m606" }, { "arges", "m135_arges" },
                            { "mamba", "marcom_mamba" }, { "thepunch", "the_punch" } }
-- AI weapons (enemies, bots): never the local player's
local function isAiWeapon(tail) local l = tail:lower(); return l:find("_ai", 1, true) ~= nil or l == "smg_tower" end
-- Weapon type: from the weapon list (achievements/weapons.lua cat), else guessed from the class name (UNVERIFIED
-- prefixes; only "Revolver_" and "LMG_" are seen so far). "unknown" never satisfies an "only X" modifier.
local Weapons = require("achievements.weapons")
local CAT_BY_PREFIX = { { "revolver", "revolver" }, { "lmg", "lmg" }, { "smg", "smg" }, { "shotgun", "shotgun" }, { "sg_", "shotgun" },
    { "ar_", "ar" }, { "assault", "ar" }, { "dmr", "marksman" }, { "sniper", "marksman" }, { "marksman", "marksman" },
    { "dual", "dual" }, { "akimbo", "dual" }, { "pistol", "pistol" }, { "hg_", "pistol" } }
function H.weaponCat(id, tail, overkill)
    if overkill then return "overkill" end
    if id and Weapons.CAT[id] then return Weapons.CAT[id] end
    local t = tostring(tail or ""):lower()
    for _, c in ipairs(CAT_BY_PREFIX) do if t:sub(1, #c[1]) == c[1] then return c[2] end end
    return "unknown"
end
local unmappedLogged = {}
-- Weapon class name -> id, class tail, overkill?, kind ("gun" | "melee" | "throwable").
-- Overkill: class tail "OVK_..." (verified: BP_RangedWeapon_OVK_ARGES_C, _OVK_HET5_C; the old guess, "overkill" in the
-- asset path, never matched) or a weapon listed as overkill in achievements/weapons.lua.
function H.weaponFromClass(cn)
    if type(cn) ~= "string" then return nil end
    local tail = cn:match("^BP_RangedWeapon_(.+)_C$") or cn:match("^BP_MeleeWeapon_(.+)_C$")
    if tail then
        if isAiWeapon(tail) then return nil end
        local id = WEAPON_BY_CLASS[tail]
        local overkill = tail:sub(1, 4) == "OVK_" or (id ~= nil and Weapons.CAT[id] == "overkill")
        return id, tail, overkill, cn:find("^BP_MeleeWeapon_") and "melee" or "gun"
    end
    tail = cn:match("^BP_(.+)_C$") or cn
    local t = THROWABLE_BY_CLASS[tail]
    if t then return t, tail, Weapons.CAT[t] == "overkill", Weapons.CAT[t] and "gun" or "throwable" end
    return nil, tail, false, nil
end
local function noteWeapon(id, tail, overkill, kind, obj)
    pcall(Collect.value, kind == "throwable" and "throwable" or "weapon", tail,
        { id = id or "?", overkill = overkill or false, path = (fullName(obj) or ""):sub(1, 160) })
    if not id and kind and not unmappedLogged[tail] then
        unmappedLogged[tail] = true
        log("unmapped weapon class '" .. tail .. "' - add it to WEAPON_BY_CLASS / THROWABLE_BY_CLASS in hookdefs.lua")
    end
end
local function currentWeapon(controller)
    local pawn = (function() local ok, v = pcall(function() return controller.Pawn end); if ok then return v end end)()
    if not pawn then return nil end
    local ok, eq = pcall(function() return pawn.CurrentEquippable end)
    local cn = ok and className(eq) or nil
    if not cn then return nil end
    local id, tail, overkill, kind = H.weaponFromClass(cn)
    noteWeapon(id, tail, overkill, kind, eq)
    return id, tail, overkill
end
-- The weapon that dealt this hit: DamageCauser (verified parameter of both damage functions: the gun, the grenade,
-- the knife), the damage type for Overkill explosions, else the equipped weapon.
local function hitWeapon(controller, causer, dtype)
    local cn = className(causer)
    local id, tail, overkill, kind = H.weaponFromClass(cn)
    local dt = (className(dtype) or ""):lower()
    if not id then
        for _, o in ipairs(OVK_BY_DAMAGETYPE) do
            if dt:find(o[1], 1, true) then id, tail, overkill, kind = o[2], tail or o[1], true, "gun"; break end
        end
    end
    if kind then noteWeapon(id, tail, overkill, kind, causer) end
    if not kind then id, tail, overkill = currentWeapon(controller); kind = id and "gun" or nil end
    local melee = dt:find("melee", 1, true) ~= nil or kind == "melee"
    return id, tail, overkill, kind, melee
end

H.assumeMissionSuccess = true   -- result struct unreadable yet => count every finished mission (see MissionResult below)

local function readMissionSuccess(res)
    -- verified: SBZEndMissionResultData.MissionResult = 1 (and GetMissionResult() = 1) after a successful heist.
    -- Other values are treated as failure and logged so we learn them.
    local okR, r = pcall(function() return res.MissionResult end)
    if okR and type(r) == "number" then
        if r ~= 1 then log("MissionResult = " .. r .. " (not 1: counted as NOT completed)") end
        return r == 1, "MissionResult=" .. r
    end
    for _, k in ipairs({ "bSuccess", "bSuccessful", "Success", "bMissionSuccess", "bCompleted", "bWon", "bVictory", "bFailed" }) do
        local ok, v = pcall(function() return res[k] end)
        if ok and v ~= nil then
            if type(v) == "userdata" then local g, x = pcall(function() return v:get() end); if g then v = x end end
            if type(v) == "boolean" then
                if k == "bFailed" then return not v, k end
                return v, k
            end
        end
    end
end

local dumped = false
local function dumpStructOnce(res)
    if dumped then return end
    dumped = true
    local names = {}
    pcall(function() res:ForEachProperty(function(p) names[#names + 1] = p:GetFName():ToString() end) end)
    log("MissionResult struct props: " .. (#names > 0 and table.concat(names, ", ") or "(unreadable)"))
    for _, k in ipairs(names) do
        local ok, v = pcall(function() return res[k] end)
        if ok then log("  " .. k .. " = " .. tostring(num(v) or v)) end
    end
end

-- EPD3HeistState: values >= LOUD_STATE mean loud (verified: 2 when the alarm went off, then 3 / 5). The value at
-- mission end is recorded (DEBUG / wiki: heist_state) so a stealth finish state can be checked against this.
H.LOUD_STATE = 2
local function loudNow(gs)
    local ok, s = pcall(function() return gs.CurrentHeistState end)
    s = ok and num(s) or nil
    if s then pcall(Collect.value, "heist_state_end", tostring(s), { heist = currentHeist() or "unknown", loudSeen = Ctx.loud }) end
    return s ~= nil and s >= H.LOUD_STATE
end

local function countPlayers()
    local ok, list = pcall(function() return FindAllOf("BP_PlayerState_C") end)
    if ok and type(list) == "table" then return #list end
end


-- Damage dealt BY THE LOCAL PLAYER: HandleTakePointDamage / HandleTakeRadialDamage run on the victim
-- (verified: a1 = victim, a2 = damage, a3 = instigator controller "BP_PlayerController_C", a6 = bone name for point damage).
local function isLocalPlayer(controller)
    if (className(controller) or "") ~= "BP_PlayerController_C" then return false end
    local l = call(controller, "IsLocalController")
    if type(l) == "userdata" then local ok, g = pcall(function() return l:get() end); if ok then l = g end end
    return l ~= false
end
-- The local player's pawn (the controller IsLocalController says is ours; on a host every player has one).
function H.localPawn()
    local ok, list = pcall(FindAllOf, "BP_PlayerController_C")
    if not ok or type(list) ~= "table" then return nil end
    for _, c in ipairs(list) do
        if isLocalPlayer(c) then local okP, pawn = pcall(function() return c.Pawn end); return okP and pawn or nil end
    end
end
-- Is this actor the local player's pawn or player state? true / false, nil = cannot tell.
function H.isLocalActor(a)
    if a == nil then return nil end
    local pawn = H.localPawn()
    if not pawn then return nil end
    local okPS, ps = pcall(function() return pawn.PlayerState end)
    local fa, fp, fs = fullName(a), fullName(pawn), okPS and fullName(ps) or nil
    if not fa then return nil end
    return fa == fp or (fs ~= nil and fa == fs)
end
local function boneName(b)
    if type(b) == "string" then return b end
    if b ~= nil then local ok, s = pcall(function() return b:ToString() end); if ok and type(s) == "string" then return s end end
    return ""
end
local function recordHit(victim, damage, controller, bone, radial, dtype, causer)
    if not isLocalPlayer(controller) then return nil end
    local key = fullName(victim); if not key then return nil end
    Ctx.hitN = Ctx.hitN + 1
    if Ctx.hitN > 4000 then Ctx.lastHit = {}; Ctx.hitN = 0 end   -- bounded memory
    local head = boneName(bone):lower():find("head", 1, true) ~= nil
    local prev = Ctx.lastHit[key]
    local weapon, weaponClass, overkill, kind, melee = hitWeapon(controller, causer, dtype)
    if radial then Ctx.explosiveUsed = true end
    if overkill then Ctx.overkillUsed = true end
    Ctx.lastHit[key] = { t = os.clock(), head = head or (prev and prev.head and os.clock() - prev.t < 1) or false,
                         radial = radial or false, weapon = weapon, weaponClass = weaponClass, overkill = overkill or false,
                         throwable = kind == "throwable", melee = melee or false }
    return { victim = key, damage = num(damage) or 0, headshot = head, radial = radial or false, weapon = weapon,
             weaponClass = weaponClass, melee = melee or false }
end

-- ===== Interactions (drills, hacking, lockpicks, pagers, safes, hostage trades) =====
-- One generic game RPC fires when ANY interaction completes: SBZInteractorComponent:Multicast_CompletedInteraction
-- (name from the discovery scan; arguments UNVERIFIED). The interacted object's class decides the kind.
-- Every class seen is listed on the DEBUG page (Interactions) with the kind it was given, so this table can be fixed.
H.INTERACTIONS = {
    { kind = "drill",    match = { "drill" } },                          -- UNVERIFIED: may also count placing a drill
    { kind = "hack",     match = { "hack", "computer", "laptop", "terminal", "keypad" } },
    { kind = "pager",    match = { "pager" } },
    { kind = "trade",    match = { "trade", "hostage" } },
    { kind = "safe",     match = { "safe", "deposit", "lockbox" } },
    { kind = "lockpick", match = { "lockpick", "door", "gate" } },       -- UNVERIFIED: any door interaction counts
}
local function interactionKind(cls, obj)
    local l = (cls or ""):lower()
    for _, k in ipairs(H.INTERACTIONS) do
        for _, m in ipairs(k.match) do if l:find(m, 1, true) then return k.kind end end
    end
    -- interacting with a dead guard = answering his pager (UNVERIFIED: alive check)
    if l:match("^ch_") and (l:find("guard", 1, true) or l:find("cop", 1, true)) then
        local alive = call(obj, "IsAlive")
        if type(alive) == "userdata" then local ok, g = pcall(function() return alive:get() end); if ok then alive = g end end
        if alive == false then return "pager" end
        return "tie"
    end
    return "other"
end
local function isLocallyOwned(component)
    local owner = call(component, "GetOwner")
    if not owner then return true end            -- unknown: count it (solo play is the common case)
    local lc = call(owner, "IsLocallyControlled")
    if type(lc) == "userdata" then local ok, g = pcall(function() return lc:get() end); if ok then lc = g end end
    if lc == nil then
        local ctrl = call(owner, "GetController") or (function() local ok, v = pcall(function() return owner.Controller end); if ok then return v end end)()
        if ctrl then return isLocalPlayer(ctrl) end
        return true
    end
    return lc ~= false, owner
end

H.defs = {
    -- Every death of a character fires SBZCharacter:Multicast_OnKill on the DEAD character (verified: self = victim).
    -- Killer + headshot come from the damage hooks below; the weapon is still unknown.
    { event = "enemy.killed", candidates = {
        { path = "/Script/Starbreeze.SBZCharacter:Multicast_OnKill", when = "post",
          extract = function(self)
              local full = fullName(self); if not full or Ctx.killedSeen[full] then return nil end
              local cls = className(self) or ""
              local kind, etype = classify(cls)
              if kind then pcall(Collect.value, "character", cls, { kind = kind, type = etype, heist = currentHeist() or "unknown" }) end
              if kind == "civilian" then   -- civilian killed by the local player (No Civ Kills)
                  local hit = Ctx.lastHit[full]
                  if hit and os.clock() - hit.t <= 10 then Ctx.killedSeen[full] = true; Ctx.civKills = Ctx.civKills + 1 end
                  return nil
              end
              if kind ~= "enemy" then return nil end
              -- only kills whose last damage came from the local player (verified source of the instigator, see recordHit)
              local hit = Ctx.lastHit[full]
              if not hit or os.clock() - hit.t > 10 then return nil end
              Ctx.lastHit[full] = nil
              Ctx.killedSeen[full] = true; Ctx.killedN = Ctx.killedN + 1
              local wcat = (hit.radial or hit.throwable) and "explosive" or H.weaponCat(hit.weapon, hit.weaponClass, hit.overkill)
              if hit.throwable then wcat = "throwable" end
              if hit.radial and hit.overkill then wcat = "overkill" end
              if not hit.radial and not hit.throwable then Ctx.cats[wcat] = true end
              return { headshot = hit.head, enemyType = etype, explosive = hit.radial, weapon = hit.weapon, weaponClass = hit.weaponClass,
                       overkill = hit.overkill, weaponCat = wcat, throwable = hit.throwable, melee = hit.melee,
                       loud = Ctx.loud, heist = currentHeist() or "unknown", time = H.now() }
          end },
    } },
    -- bookkeeping only (no achievement listens): remembers who damaged whom, hit location, explosion or bullet
    { event = "damage.dealt", candidates = {
        { path = "/Script/Starbreeze.SBZCharacter:HandleTakePointDamage", when = "pre",
          -- verified: (DamagedActor, Damage, InstigatedBy, HitLocation, HitComponent, BoneName, ShotFromDirection, DamageType, DamageCauser)
          extract = function(self, victim, dmg, ctrl, _loc, _comp, bone, _dir, dtype, causer)
              return recordHit(self, dmg, ctrl, bone, false, dtype, causer) end },
        { path = "/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage", when = "pre",
          -- verified: (DamagedActor, Damage, InstigatedBy, HitInfos, Params, Origin, DamageType, DamageCauser)
          extract = function(self, victim, dmg, ctrl, _infos, _params, _origin, dtype, causer)
              return recordHit(self, dmg, ctrl, nil, true, dtype, causer) end },
    } },
    -- Local player fired a shot. Currently only hosts the game-thread player inspector (Ctrl+1); later: weapon id.
    { event = "player.fired", candidates = {
        { path = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile", when = "post",
          extract = function(self)
              if (className(self) or "") ~= "SBZPlayerAbilitySystemComponent" then return nil end
              Ctx.teamShots = Ctx.teamShots + 1   -- any player of the crew (multicast): "no one fired a shot"
              pcall(function() require("game.inspect").runIfArmed(self) end)
              return nil
          end },
    } },
    { event = "kill.streak", candidates = {} },  -- derived from enemy.killed (derived.lua)

    -- Interaction finished (any kind, see H.INTERACTIONS). Local player only.
    { event = "interaction.completed", candidates = {
        { path = "/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction", when = "post",
          extract = function(self, ...)
              local isLocal, owner = isLocallyOwned(self)
              if not isLocal then return nil end
              -- a1 = the interactable COMPONENT (verified: SBZInteractableComponent, SBZInteractableDoorComponent,
              -- SBZAICharacterInteractableComponent, ...), a2 = bIsInstant. The kind comes from the component's
              -- owner (the drill, computer, door, guard): with the component alone almost everything was "other".
              local target
              for _, a in ipairs({ ... }) do
                  if type(a) ~= "number" and type(a) ~= "boolean" and type(a) ~= "string" and className(a) and a ~= owner then target = a; break end
              end
              local comp = className(target) or "?"
              local actor = call(target, "GetOwner")
              local actorCls = className(actor) or comp
              local kind = interactionKind(actorCls .. " " .. comp, actor or target)
              local heist = currentHeist() or "unknown"
              pcall(Collect.value, "interaction", actorCls, { kind = kind, heist = heist, component = comp })
              if kind == "trade" then Ctx.trades = Ctx.trades + 1 end
              return { kind = kind, class = actorCls, component = comp, heist = heist }
          end },
    } },
    -- Door hit by gunfire / explosives (breach props). Each door counts once per mission. UNVERIFIED: who shot it.
    { event = "door.shot", candidates = {
        { path = "/Script/Starbreeze.SBZInteractableDoor:HandleBreachPropDamageHits", when = "post",
          extract = function(self)
              local key = fullName(self); if not key then return nil end
              Ctx.doorsShot = Ctx.doorsShot or {}
              if Ctx.doorsShot[key] then return nil end
              Ctx.doorsShot[key] = true
              pcall(Collect.value, "door", className(self) or "?", { heist = currentHeist() or "unknown" })
              return { door = className(self), heist = currentHeist() or "unknown" }
          end },
    } },

    -- Going loud: fires once on the local HUD (verified at 101.5s). Second source: the heist state on the game state
    -- (verified 2026-12-14: HeistState 2 at the same second the HUD said loud, later 3 / 5 = assault phases). Heists that
    -- START loud (Party Powder) never call either, so heist.completed also reads the state (see loudNow below).
    { event = "heist.loud", candidates = {
        { path = "/Script/Starbreeze.PD3HUDRoomStatusWidget:HandleHeistGoneLoud", when = "post",
          extract = function() if Ctx.loud then return nil end; Ctx.loud = true; return {} end },
        { path = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetHeistState", when = "post",
          extract = function(self, state)
              local s = num(state)
              pcall(Collect.value, "heist_state", tostring(s), { heist = currentHeist() or "unknown" })
              if Ctx.loud or not s or s < H.LOUD_STATE then return nil end
              Ctx.loud = true; return {}
          end },
    } },

    -- Mission end. Fires once on the game state (verified): self = BP_HeistGameState_C, a1 = SBZEndMissionResultData.
    { event = "heist.completed", candidates = {
        { path = "/Script/Starbreeze.SBZMissionState:Multicast_MissionResult", when = "post",
          extract = function(self, res)
              -- Fires TWICE per mission (verified 2026-12-14, all 4 heists; the 2nd call came after our reset and
              -- reported 0 downs / 0 kills / stealth = fake Flawless, Pacifist, Ghost). Only the first one counts.
              local key0 = fullName(self) or "?"
              if Ctx.resultFor == key0 then return nil end
              Ctx.resultFor = key0
              dumpStructOnce(res)
              if loudNow(self) then Ctx.loud = true end
              local success, key = readMissionSuccess(res)
              if success == nil then
                  local r = call(self, "GetMissionResult")
                  if r ~= nil then log("GetMissionResult() = " .. tostring(num(r) or r)) end
                  success = H.assumeMissionSuccess
              end
              local heist = heistFromPath(fullName(self)) or Ctx.heist or "unknown"
              local idx = num(call(self, "GetDifficultyIdx"))
              local payload = {
                  heist = heist, difficulty = DIFF_BY_IDX[idx] or "normal",
                  stealth = not Ctx.loud, solo = (countPlayers() or 1) <= 1,
                  downs = Ctx.downs, duration = num(call(self, "GetMissionTime")) or 0, bags = Ctx.bags,
                  kills = Ctx.killedN, civKills = Ctx.civKills, weaponCats = H.catList(Ctx.cats),
                  overkillUsed = Ctx.overkillUsed, explosiveUsed = Ctx.explosiveUsed, trades = Ctx.trades,
                  teamShots = Ctx.teamShots, bagsCarried = Ctx.bagsCarried, maxBagCarry = Ctx.maxCarry,
                  skillPoints = H.skillPoints(), loot = Ctx.loot,
                  -- the mod did not see the whole mission (started mid-heist): "without X" achievements skip it
                  partial = Ctx.partial or nil,
              }
              if Ctx.carryStart then payload.maxBagCarry = math.max(payload.maxBagCarry, H.now() - Ctx.carryStart) end
              local okC, civ = pcall(function() return res.bAllCiviliansAlive end)
              if okC and type(civ) == "boolean" then payload.civiliansAlive = civ end
              local okT, mt = pcall(function() return res.MissionTime end)
              if okT and type(mt) == "number" then payload.duration = mt end
              log("difficulty idx raw = " .. tostring(idx))
              pcall(Collect.value, "difficulty", tostring(idx), { heist = heist, assumed = payload.difficulty })
              log(string.format("mission result: success=%s (%s) heist=%s diff=%s stealth=%s downs=%d kills=%d bags=%d%s",
                  tostring(success), tostring(key), heist, tostring(payload.difficulty), tostring(payload.stealth),
                  Ctx.downs, Ctx.killedN, Ctx.bags, Ctx.partial and " PARTIAL (mod started mid-heist)" or ""))
              resetMission()
              if not success then return nil end
              return payload
          end },
    } },

    -- One display-value query per secured bag on the local HUD (verified: 7 calls for 7 notifications);
    -- the post-hook's last parameter should be the return value (UNVERIFIED: raw value is logged).
    { event = "loot.secured", candidates = {
        { path = "/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayValue", when = "post",
          extract = function(self, a1, a2, ...)
              -- verified 2026-12-14: one argument is the bag's value as a number (135441), the other the SBZBagType
              -- object (DA_RareMinerals); take them by type, not by position.
              local bagType, ret = a1, a2
              if type(a1) == "number" or (type(a2) ~= "number" and className(a2)) then bagType, ret = a2, a1 end
              local v = num(ret)
              local bag = (fullName(bagType) or ""):match("%.([%w_]+)$") or (fullName(bagType) or ""):match("(DA_[%w_]+)") or "?"
              -- an Overkill weapon drop is a bag too (DA_OverkillWeaponBagType): never loot
              if bag:lower():find("overkill", 1, true) then return nil end
              Ctx.loot = (Ctx.loot or 0) + (v or 0)
              -- diagnostics (value not readable yet: ret came back as a bare UObject): describe every argument once
              if not H._lootDiag then
                  H._lootDiag = true
                  local all = { bagType, ret, ... }
                  for i = 1, #all do
                      local a = all[i]
                      log(string.format("loot arg%d: type=%s name=%s str=%s", i, type(a), tostring(fullName(a)),
                          tostring((function() local ok, x = pcall(function() return a:ToString() end); return ok and x or nil end)())))
                  end
              end
              local heist = currentHeist() or "unknown"
              H._bagTypes = H._bagTypes or {}
              pcall(Collect.value, "bag", heist .. "/" .. bag, { heist = heist, bag = bag })
              if not H._bagTypes[heist .. "/" .. bag] then   -- needed to verify the bag patterns in achievements/heists.lua
                  H._bagTypes[heist .. "/" .. bag] = true
                  log("loot bag type '" .. bag .. "' on heist " .. heist .. " (value raw=" .. tostring(ret) .. ")")
              end
              -- the bag counts even when its value is not readable (heist-specific "secure N bags of X")
              return { value = v or 0, bag = bag, heist = heist }
          end },
    } },
    { event = "bag.secured", candidates = {
        { path = "/Script/Starbreeze.SBZBagManager:Multicast_SecureBag", when = "post",
          extract = function() Ctx.bags = Ctx.bags + 1; return {} end },
    } },

    -- Downed count: a1 = new downed count of that player's attribute set (verified 1.0 after the first down).
    { event = "player.downed", candidates = {
        { path = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetDownedCount", when = "post",
          extract = function(self, count)
              local c, key = num(count) or 0, fullName(self) or "?"
              if c > (Ctx.downedSeen[key] or 0) then
                  Ctx.downedSeen[key] = c
                  -- every player's attribute set replicates this: only the local player's downs count (Flawless,
                  -- Saint, ...). Owner unreadable = counted (safe side: a missed Flawless beats a free one).
                  local owner = call(self, "GetOwningActor")
                  if owner ~= nil and H.isLocalActor(owner) == false then return nil end
                  Ctx.downs = Ctx.downs + 1
                  return {}
              end
          end },
    } },
    -- Bag carrying (Hot Potato modifier). UNVERIFIED guesses from the function list: a carried bag finishes attaching
    -- to its carrier (pick-up), the carrier throws it (release). Without both firing, bagsCarried stays 0 and the
    -- Hot Potato achievements cannot complete (they need at least one carried bag).
    { event = "bag.carried", candidates = {
        { path = "/Script/Starbreeze.SBZCarriedBag:BP_AttachmentComplete", when = "post",
          extract = function(self)
              local okO, owner = pcall(function() return self:GetOwner() end)
              if okO and owner and owner == H.localPawn() then Ctx.carryStart = H.now() end
              return nil
          end },
        { path = "/Script/Starbreeze.SBZCharacter:Server_ThrowBag", when = "pre",
          extract = function(self)
              if not Ctx.carryStart or self ~= H.localPawn() then return nil end
              local secs = H.now() - Ctx.carryStart
              Ctx.carryStart = nil
              Ctx.bagsCarried, Ctx.maxCarry = Ctx.bagsCarried + 1, math.max(Ctx.maxCarry, secs)
              return { seconds = secs }
          end },
    } },
    -- Overkill weapon called in by the local player (No Overkill modifier; UNVERIFIED). Kills with an Overkill weapon
    -- also set it (enemy.killed overkill).
    { event = "overkill.equipped", candidates = {
        { path = "/Script/Starbreeze.SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip", when = "post",
          extract = function(self)
              if H.isLocalActor(self) == true then Ctx.overkillUsed = true; return {} end
          end },
    } },

    -- Revive finished: shown on the HUD (verified once). Not yet checked who revived whom.
    { event = "player.revived", candidates = {
        { path = "/Script/Starbreeze.PD3ActionNotificationWidget:OnRevive", when = "post",
          extract = function() return {} end },
    } },

    -- ===== added from the recordings of 2026-12-14 (every function below fired in those heists) =====
    -- The game's OWN per-player stat counter (Client_ RPC = only the owning player's machine runs it; self is still
    -- compared with the local player state, because a host calls it for every player). Codes seen: zip-tie, mask-on,
    -- ammo-pickup, place-ecm, slide-distance (increment = centimetres). Every new code is logged once and listed on the
    -- DEBUG tab (stat codes), so achievements can be added for it (achievements/stats.lua).
    { event = "stat.incremented", candidates = {
        { path = "/Script/Starbreeze.SBZPlayerState:Client_IncrementStat", when = "post",
          extract = function(self, code, inc)
              if H.isLocalActor(self) == false then return nil end
              local c = str(code); if not c or c == "" then return nil end
              local n = num(inc) or 1
              pcall(Collect.value, "stat", c, { heist = currentHeist() or "unknown", example = n })
              H._statsSeen = H._statsSeen or {}
              if not H._statsSeen[c] then H._statsSeen[c] = true; log("game stat '" .. c .. "' +" .. tostring(n)) end
              return { code = c, amount = n, heist = currentHeist() or "unknown" }
          end },
    } },
    -- Local player tased (PlayerState:Multicast_SetTaserTase(true), verified in Road Rage / Rock the Cradle).
    { event = "player.tased", candidates = {
        { path = "/Script/Starbreeze.SBZPlayerState:Multicast_SetTaserTase", when = "post",
          extract = function(self, on)
              if on ~= true and num(on) ~= 1 then return nil end
              if H.isLocalActor(self) ~= true then return nil end
              return { heist = currentHeist() or "unknown" }
          end },
    } },
    -- Local player grabbed a human shield (Character:Multicast_HumanShieldInstigatorSlotReached on the grabbing
    -- heister, verified twice in Rock the Cradle).
    { event = "humanshield.taken", candidates = {
        { path = "/Script/Starbreeze.SBZCharacter:Multicast_HumanShieldInstigatorSlotReached", when = "post",
          extract = function(self)
              if H.isLocalActor(self) ~= true then return nil end
              return { heist = currentHeist() or "unknown" }
          end },
    } },
    -- Crew events: things the CREW did (multicasts without a reliable "who": counted for everyone in the heist, the
    -- achievements say "you or your crew"). All verified firing on 2026-12-14.
    { event = "crew.event", candidates = {
        { path = "/Script/Starbreeze.SBZAIDrone:Multicast_OnKill", when = "post",
          extract = function(self) return { what = "drone", class = className(self), heist = currentHeist() or "unknown" } end },
        { path = "/Script/Starbreeze.SBZAIShield:Multicast_ShieldBreak", when = "post",
          extract = function(self) return { what = "shield_break", class = className(self), heist = currentHeist() or "unknown" } end },
        { path = "/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed", when = "post",
          -- AITaserBattery_C = a taser's battery, SBZAIGrenadeBelt = a grenadier's belt
          extract = function(self)
              local cls = className(self) or "?"
              local l = cls:lower()
              local what = l:find("taser", 1, true) and "taser_battery" or (l:find("grenade", 1, true) and "grenade_belt") or "weak_point"
              return { what = what, class = cls, heist = currentHeist() or "unknown" }
          end },
        { path = "/Script/Starbreeze.SBZAICharacter:Multicast_Surrender", when = "post",
          extract = function(self)
              local kind, etype = classify(className(self) or "")
              return { what = "surrender", class = className(self), enemyType = etype, heist = currentHeist() or "unknown" }
          end },
    } },
}

-- PROBES: exact functions to trace (F3) with their arguments. Taken from the first discovery run (heist, UE5 build).
-- Goal of the next trace: see which of these fire when you kill / secure a bag / finish / go down, and with what arguments.
-- Trace the keyword matches too? OFF: hooking ~500 functions (some run on worker threads) is the prime suspect for a
-- hard crash (EXCEPTION_ACCESS_VIOLATION in lua_rawgeti while building hook arguments). Probes only.
H.traceKeywords = false

H.probes = {
    -- heist tasks: interactions (drill, hack, pager, lockpick, safe, trade), shot doors, Overkill weapon
    "/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction",
    "/Script/Starbreeze.SBZInteractorComponent:Server_CompleteInteraction",
    "/Script/Starbreeze.SBZInteractableDoor:HandleBreachPropDamageHits",
    "/Script/Starbreeze.SBZPlaceableToolBase:OnServerCompleteInteraction",
    "/Script/Starbreeze.SBZHackableActor:OnAckCompleteInteraction",
    "/Script/Starbreeze.SBZToolHackableInterface:OnHackingSyncCompleted",
    "/Script/Starbreeze.SBZCarriedHackableKey:Multicast_OnHackComplete",
    "/Script/Starbreeze.SBZLevelScriptActor:OnOverkillWeaponRequested",
    "/Script/Starbreeze.SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip",
    -- the game's OWN statistics counters (Client_* only runs for the local player: ideal for per-player achievements)
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatistics",
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared",
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementStat",
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementStatsArray",
    "/Script/Starbreeze.SBZMissionState:Multicast_IncrementPlayerStatistics",
    -- damage feed (what you deal, with type / critical flag) and the game's event broker
    "/Script/Starbreeze.SBZDamageFeedBridge:OnGameDamageEvent",
    "/Script/Starbreeze.SBZDamageFeedContainer:OnDamageDealt",
    "/Script/Starbreeze.SBZGameEventBroker:PostOnLoudNoiseInStealth",
    -- throwables / melee / stealth
    "/Script/Starbreeze.SBZThrowable:OnThrow",
    "/Script/Starbreeze.SBZThrowableKnife:Multicast_FireKnife",
    "/Script/Starbreeze.SBZGrenade:OnExplosion",
    "/Script/Starbreeze.SBZGrenadeProjectile:Multicast_ReplicateExplosion",
    "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_Melee",
    "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireGrenadeProjectile",
    "/Script/Starbreeze.PD3DetectionMeter:OnPlayerDetected",
    -- weapons / who dealt the damage (next round: shoot with primary AND secondary, headshot, melee, throw a grenade)
    "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponEnd",
    "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildup",
    "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile",
    "/Script/Starbreeze.SBZCharacter:Multicast_SetEquipStateAndIndex",
    "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex",
    "/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee",
    "/Script/Starbreeze.SBZCharacter:HandleTakePointDamage",
    "/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage",
    "/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex",
    "/Script/Starbreeze.SBZPlayerState:Multicast_SetLoadout",
    "/Script/Starbreeze.SBZMissionState:PostOnTakenDamageEvent",
    -- kills
    "/Script/Starbreeze.SBZPlayerState:Multicast_OnKill",
    "/Script/Starbreeze.SBZPlayerState:OnRep_OnKillNetID",
    "/Script/Starbreeze.SBZCharacter:Multicast_OnKill",
    "/Script/Starbreeze.SBZCharacter:BP_OnKill",
    "/Script/Starbreeze.SBZAIController:OnEnemyKilled",
    "/Script/Starbreeze.SBZAISquad:OnMemberKilled",
    "/Script/Starbreeze.SBZSpawnWaveManager:OnPawnKilled",
    "/Script/Starbreeze.PD3ActionNotificationWidget:OnAICharacterKilled",
    "/Script/Starbreeze.SBZCharacterVoiceComponent:OnDeath",
    -- mission end / result
    "/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd",
    "/Script/Starbreeze.SBZMissionState:Multicast_MissionResult",
    "/Script/Starbreeze.SBZMissionState:GetMissionResult",
    "/Script/Starbreeze.SBZMissionState:GetMissionResultData",
    "/Script/Starbreeze.SBZStateMachineStateActionPhase:HandleMissionEnd",
    "/Script/Starbreeze.SBZStateMachineStateOutro:HandleMissionResultReady",
    "/Script/Starbreeze.SBZResultsScreenBaseWidget:OnMissionResultReady",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersHaveKilledCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersHaveSpecialKilledCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersBeenKilledCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersBeenRevivedCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetTotalNumberOfSecuredBags",
    -- heist state / stealth (HandleHeistGoneLoud already fired once when going loud)
    "/Script/Starbreeze.PD3HeistGameState:Multicast_SetHeistState",
    "/Script/Starbreeze.PD3HeistGameState:OnRep_CurrentHeistState",
    "/Script/Starbreeze.PD3HUDRoomStatusWidget:HandleHeistGoneLoud",
    "/Script/Starbreeze.PD3DetectionMeterContainer:HandleHeistGoneLoud",
    -- bags / loot
    "/Script/Starbreeze.SBZBagManager:SecureBag",
    "/Script/Starbreeze.SBZBagManager:Multicast_SecureBag",
    "/Script/Starbreeze.SBZLevelScriptActor:OnBagSecured",
    "/Script/Starbreeze.SBZLevelScriptActor:OnAllBagSecured",
    "/Script/Starbreeze.SBZHUDLootSecureNotification:OnBagSecured",
    "/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayValue",
    "/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayName",
    "/Script/Starbreeze.PD3GameIntensityAnalyzer:HandleBagSecured",
    "/Script/Starbreeze.SBZLevelScriptActor:OnPlayerPickedUpBag",
    "/Script/Starbreeze.SBZInstantLoot:OnLooted",
    "/Script/Starbreeze.SBZMissionState:OnInstantLootTaken",
    -- downs / revives
    "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetDownedCount",
    "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_DownedCount",
    "/Script/Starbreeze.SBZPlayerCharacter:Multicast_ReviveInteractionStarted",
    "/Script/Starbreeze.PD3ReviveInteractionWidget:OnReviveInteractionEnded",
    "/Script/Starbreeze.PD3ActionNotificationWidget:OnRevive",
    -- the game's own challenge/achievement system (may be a better source for some stats)
    "/Script/Starbreeze.SBZAchievementManager:OnChallengeCompleted",
    "/Script/Starbreeze.SBZPlayerState:Client_ChallengeCompleted",
    "/Script/Starbreeze.SBZObjective:Complete",
}

-- Classes whose full function list we want (F4 -> classes.txt): where weapons / damage / local player live.
H.classPatterns = { "SBZGameEventBroker", "SBZDamageFeed", "SBZEquippable", "SBZRangedWeapon", "SBZMeleeComponent",
                    "SBZGrenade", "SBZAbilitySystemComponent", "SBZPawnAttributeSet", "PD3DetectionMeter",
                    "SBZPlayerState", "SBZPlayerCharacter", "SBZCharacter", "SBZMissionState", "SBZMissionResultLibrary",
                    "SBZWeapon", "SBZThrowable", "SBZHealth", "SBZDamage", "SBZBagManager", "PD3HeistGameState",
                    "SBZAchievementManager", "SBZChallengeManager", "SBZPlayerController", "PD3ActionNotificationWidget" }

-- Keywords for F2 / keyword part of F3. Second discovery pass adds the weapon / damage vocabulary.
H.keywords = { "Death", "Kill", "Die", "Heist", "Mission", "Objective", "Loot", "Secure", "Bag",
               "Payout", "Complete", "Success", "Fail", "Down", "Revive", "Headshot",
               "Damage", "Weapon", "Fire", "Shoot", "Hit", "Throw", "Grenade", "Explo", "Stun", "Smoke", "Flash",
               "Shock", "Melee", "Knife", "Projectile", "Equip", "Health", "Hurt", "Stealth", "Detect", "Alarm",
               "Trade", "Hostage", "Pager", "Drill", "Hack", "Lockpick", "Safe", "Door", "Interact", "Overkill" }

return H
