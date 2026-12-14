-- Achievements from data recorded on 2026-12-14 (every source below fired in those heists).
--   stat.incremented{ code, amount }  the game's OWN per-player counters (PlayerState:Client_IncrementStat)
--   player.tased, humanshield.taken   local player only
--   crew.event{ what }                drones, shields, weak points, surrenders: counted for the whole crew
--   heist.completed{ loot }           loot value secured in one mission
-- NEW STAT CODES: the mod logs every code it sees ("game stat '<code>'") and the DEBUG tab lists them; add a row to
-- STATS for each one worth an achievement.
local Lib = require("achievements.lib")

local STATS = {
    { code = "zip-tie", prefix = "stat_ziptie", unit = "zip-ties", title = "Tied Up", thresholds = { 10, 50, 250, 1000 },
      names = { "Hands Where I Can See Them", "Cable Guy", "Knot Master", "Zip It" },
      describe = function(g) return "Zip-tie " .. Lib.fmt(g) .. " civilians or guards." end },
    { code = "mask-on", prefix = "stat_mask", unit = "times", title = "Mask On", thresholds = { 10, 100, 500 },
      names = { "Mask Up", "Show Time", "Face of the Crew" },
      describe = function(g) return "Put your mask on " .. Lib.fmt(g) .. " times." end },
    { code = "ammo-pickup", prefix = "stat_ammo", unit = "pickups", title = "Ammo", thresholds = { 100, 1000, 5000 },
      names = { "Scavenger", "Hoarder", "Bottomless Pockets" },
      describe = function(g) return "Pick up ammo " .. Lib.fmt(g) .. " times." end },
    { code = "place-ecm", prefix = "stat_ecm", unit = "ECMs", title = "ECM", thresholds = { 1, 25, 100 },
      names = { "Radio Silence", "Signal Jammer", "Dead Air" },
      describe = function(g) return g == 1 and "Place an ECM jammer." or ("Place " .. Lib.fmt(g) .. " ECM jammers.") end },
    -- increment in centimetres (91.659 for one slide): counted in metres
    { code = "slide-distance", prefix = "stat_slide", unit = "m", title = "Slide", thresholds = { 100, 1000, 10000, 42195 },
      names = { "Baseball Slide", "Slippery", "Greased Lightning", "Slide Marathon" },
      amount = function(p) return (p.amount or 0) / 100 end,
      describe = function(g) return "Slide a total of " .. Lib.fmt(g) .. " metres." end },
}

local CREW = {
    { what = "drone", prefix = "crew_drones", unit = "drones", thresholds = { 5, 25, 100 },
      names = { "Clay Pigeons", "No-Fly Zone", "Skynet Who?" }, label = "shoot down %s drones" },
    { what = "shield_break", prefix = "crew_shields", unit = "shields", thresholds = { 10, 50, 250 },
      names = { "Crack the Shell", "Shield Breaker", "Glass Cannon" }, label = "break %s shields" },
    { what = "taser_battery", prefix = "crew_batteries", unit = "batteries", thresholds = { 5, 25, 100 },
      names = { "Unplugged", "Power Cut", "Blackout" }, label = "shoot %s taser batteries" },
    { what = "grenade_belt", prefix = "crew_belts", unit = "belts", thresholds = { 5, 25, 100 },
      names = { "Hot Belt", "Chain Reaction", "Own Goal" }, label = "blow up %s grenadier belts" },
    { what = "surrender", prefix = "crew_surrender", unit = "surrenders", thresholds = { 5, 25, 100 },
      names = { "Drop It", "Hands Up", "Intimidator" }, label = "make %s guards or cops surrender" },
}

local function list(R)
    for _, s in ipairs(STATS) do
        Lib.ladder(R, { prefix = s.prefix, unit = s.unit, category = "Player", event = "stat.incremented", title = s.title,
            thresholds = s.thresholds, names = s.names, describe = s.describe,
            filter = function(p) return p.code == s.code end,
            amount = s.amount or function(p) return p.amount or 1 end })
    end
    Lib.ladder(R, { prefix = "tased", unit = "times", category = "Player", event = "player.tased", title = "Tased",
        thresholds = { 1, 25, 100 }, names = { "Don't Tase Me", "Lightning Rod", "Human Battery" },
        describe = function(g) return g == 1 and "Get tased." or ("Get tased " .. Lib.fmt(g) .. " times.") end })
    Lib.ladder(R, { prefix = "humanshield", unit = "shields", category = "Player", event = "humanshield.taken", title = "Human Shield",
        thresholds = { 1, 10, 50 }, names = { "Meat Shield", "Bodyguard", "Hostage Situation" },
        describe = function(g) return g == 1 and "Grab a human shield." or ("Grab " .. Lib.fmt(g) .. " human shields.") end })
    for _, c in ipairs(CREW) do
        Lib.ladder(R, { prefix = c.prefix, unit = c.unit, category = "Crew", event = "crew.event", title = c.prefix,
            thresholds = c.thresholds, names = c.names,
            filter = function(p) return p.what == c.what end,
            describe = function(g) return "You or your crew: " .. c.label:format(Lib.fmt(g)) .. "." end })
    end
    -- loot value in one mission (heist.completed loot = what the HUD showed as secured)
    for i, v in ipairs({ 1000000, 5000000, 10000000 }) do
        R.define{ id = "loot_run_" .. i, category = "Loot", event = "heist.completed", goal = 1,
            name = ({ "Big Score", "Bank Breaker", "The Big One" })[i],
            description = "Secure $" .. Lib.fmt(v) .. " of loot in a single heist.",
            filter = function(p) return (p.loot or 0) >= v end }
    end
end

return setmetatable({ STATS = STATS, CREW = CREW }, { __call = function(_, R) return list(R) end })
