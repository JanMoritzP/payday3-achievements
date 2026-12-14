-- Combat achievements. Events: enemy.killed{headshot,enemyType,weapon}, kill.streak{streak},
-- player.revived, player.downed
local Lib = require("achievements.lib")

-- ENEMY TYPES: ids must match what hookdefs' extract() puts in payload.enemyType. Unverified names:
-- confirm/edit after the in-game discovery session.
-- Weapon types (achievements/weapons.lua cat; enemy.killed weaponCat). UNVERIFIED until weapon classes are mapped.
local WEAPON_TYPES = {
    { cat = "ar",       title = "Rifleman",      label = "assault rifles" },
    { cat = "smg",      title = "Spray and Pray", label = "SMGs" },
    { cat = "shotgun",  title = "Buckshot",      label = "shotguns" },
    { cat = "lmg",      title = "Suppressor",    label = "LMGs" },
    { cat = "marksman", title = "Sharpshooter",  label = "marksman rifles" },
    { cat = "pistol",   title = "Gunslinger",    label = "pistols" },
    { cat = "revolver", title = "Six Shooter",   label = "revolvers" },
    { cat = "dual",     title = "Akimbo",        label = "dual pistols" },
}

local ENEMY_TYPES = {
    -- key = the class name fragment (CH_<key>), label = the in-game name (fandom wiki, internal names checked there)
    { key = "sniper", label = "Snipers" },
    { key = "shield", label = "Shields" },
    { key = "taser",  label = "Zappers" },          -- internal name "taser"
    { key = "cloaker", label = "Cloakers" },
    { key = "dozer",  label = "Bulldozers" },
    { key = "grenadier", label = "Naders" },        -- internal name "grenadier" (CH_Grenadier, seen 2026-12-14)
    { key = "tower",  label = "Techies" },          -- internal name "tower" (CH_Tower, seen 2026-12-14)
}

local function define(R)
    Lib.ladder(R, { prefix = "kills", unit = "kills", category = "Combat", event = "enemy.killed", title = "Enforcer",
        thresholds = { 100, 250, 500, 1000, 2500, 5000, 10000, 100000 },
        names = { "Rookie", "Gun for Hire", "Trigger Happy", "Body Count", "Menace", "One-Man Army", "Unstoppable", "Extinction Event" },
        describe = function(g) return "Kill " .. Lib.fmt(g) .. " enemies." end })

    Lib.ladder(R, { prefix = "headshots", unit = "headshots", category = "Combat", event = "enemy.killed", title = "Marksman",
        thresholds = { 50, 150, 500, 1000, 2500, 5000 },
        names = { "Steady Aim", "Dead Eye", "Skull Collector", "Lights Out", "Headhunter", "Hole in One" },
        filter = function(p) return p.headshot == true end,
        describe = function(g) return "Get " .. Lib.fmt(g) .. " headshot kills." end })

    Lib.ladder(R, { prefix = "streak", unit = "in a row", category = "Combat", event = "kill.streak", title = "Streak", mode = "max",
        thresholds = { 5, 10, 15, 25, 50 },
        names = { "Heating Up", "On a Roll", "Rampage", "Killing Spree", "Untouchable" },
        amount = function(p) return p.streak end,
        describe = function(g) return "Reach a " .. g .. " kill streak." end })

    for _, t in ipairs(ENEMY_TYPES) do
        Lib.ladder(R, { prefix = "kill_" .. t.key, unit = "kills", category = "Special Enemies", event = "enemy.killed",
            title = t.label .. " Hunter", thresholds = { 10, 50, 150, 500 },
            names = { "Down Go the " .. t.label, t.label .. " Beware", t.label .. " Nightmare", "Bane of " .. t.label },
            filter = function(p) return p.enemyType == t.key end,
            describe = function(g) return "Kill " .. Lib.fmt(g) .. " " .. t.label:lower() .. "." end })
    end

    Lib.ladder(R, { prefix = "revives", unit = "revives", category = "Teamwork", event = "player.revived", title = "Medic",
        thresholds = { 5, 25, 100, 250, 500 },
        names = { "Helping Hand", "Field Medic", "Guardian Angel", "No Man Left Behind", "Patron Saint" },
        describe = function(g) return "Revive teammates " .. Lib.fmt(g) .. " times." end })

    for _, w in ipairs(WEAPON_TYPES) do
        Lib.ladder(R, { prefix = "wtype_" .. w.cat, unit = "kills", category = "Weapon Types", event = "enemy.killed", title = w.title,
            thresholds = { 10, 100, 500, 1000, 10000 },
            filter = function(p) return p.weaponCat == w.cat end,
            describe = function(g) return "Kill " .. Lib.fmt(g) .. " enemies with " .. w.label .. "." end })
    end
    Lib.ladder(R, { prefix = "explosive_kills", unit = "kills", category = "Weapon Types", event = "enemy.killed", title = "Demolitions",
        thresholds = { 10, 100, 1000 }, names = { "Boom", "Demolitions Expert", "Walking Explosion" },
        filter = function(p) return p.explosive == true end,
        describe = function(g) return "Kill " .. Lib.fmt(g) .. " enemies with explosives." end })
    Lib.ladder(R, { prefix = "silent_guards", unit = "guards", category = "Combat", event = "enemy.killed", title = "Silent",
        thresholds = { 10, 100, 1000 }, names = { "Lights Out, Quietly", "Night Shift", "Nobody Saw a Thing" },
        filter = function(p) return p.enemyType == "guard" and p.loud == false end,
        describe = function(g) return "Kill " .. Lib.fmt(g) .. " guards before the alarm is raised." end })
    Lib.ladder(R, { prefix = "double_kills", unit = "double kills", category = "Combat", event = "kill.multi", title = "Double",
        thresholds = { 10, 100, 500 }, names = { "Two for One", "Double Trouble", "Buy One, Get One" },
        filter = function(p) return p.count == 2 end,
        describe = function(g) return "Get " .. Lib.fmt(g) .. " double kills (two kills at once)." end })
    for i, n in ipairs({ 3, 5, 10 }) do
        R.define{ id = "grenade_multi_" .. i, category = "Combat", event = "kill.multi", goal = 1,
            name = ({ "Crowd Pleaser", "Fireworks Show", "Ten Pin Strike" })[i],
            description = "Kill " .. n .. " enemies with a single explosion.",
            filter = function(p) return p.explosive == true and p.count >= n end }
    end

    -- No melee kill ladder: the melee attack (shove) does not kill in PAYDAY 3. Kills with the melee Overkill weapons
    -- (OVE9050, Sociopath) count as Overkill and weapon kills.
    local SPECIALS = {}
    for _, t in ipairs(ENEMY_TYPES) do SPECIALS[t.key] = true end
    -- official challenge "Realistic Experience": kill 250 special enemies
    Lib.ladder(R, { prefix = "special_kills", unit = "kills", category = "Special Enemies", event = "enemy.killed", title = "Specialist",
        thresholds = { 50, 250, 1000, 2500 }, names = { "Special Treatment", "Realistic Experience", "Special Forces", "Nothing Special" },
        filter = function(p) return SPECIALS[p.enemyType] == true end,
        describe = function(g) return "Kill " .. Lib.fmt(g) .. " special enemies." end })
    -- daily challenge "Kill 10 Snipers with a marksman rifle"
    Lib.ladder(R, { prefix = "counter_sniper", unit = "snipers", category = "Special Enemies", event = "enemy.killed", title = "Counter-Sniper",
        thresholds = { 10, 50, 200 }, names = { "Counter-Sniper", "Scope Duel", "Last Sniper Standing" },
        filter = function(p) return p.enemyType == "sniper" and p.weaponCat == "marksman" end,
        describe = function(g) return "Kill " .. Lib.fmt(g) .. " snipers with a marksman rifle." end })
    Lib.ladder(R, { prefix = "throwable_kills", unit = "kills", category = "Weapon Types", event = "enemy.killed", title = "Pitcher",
        thresholds = { 10, 100, 1000 }, names = { "Good Arm", "Fastball", "Hall of Fame" },
        filter = function(p) return p.throwable == true end,
        describe = function(g) return "Kill " .. Lib.fmt(g) .. " enemies with throwables." end })
    Lib.ladder(R, { prefix = "downs", unit = "downs", category = "Combat", event = "player.downed", title = "Fallen",
        thresholds = { 10, 50, 150 },
        names = { "Face Down", "Frequent Flyer", "Floor Inspector" },
        describe = function(g) return "Go down " .. Lib.fmt(g) .. " times. (It happens.)" end })
end

return setmetatable({ ENEMY_TYPES = ENEMY_TYPES, WEAPON_TYPES = WEAPON_TYPES }, { __call = function(_, R) return define(R) end })
