-- Heist tasks: drills, hacking, pagers, lockpicking, shooting doors open, safes, hostage trades, Overkill weapons.
-- Events (game/hookdefs.lua):
--   interaction.completed{ kind, class, heist }  kind: "drill"|"hack"|"pager"|"lockpick"|"safe"|"trade"|"tie"|"other"
--   door.shot{ door, heist }                      a door damaged by gunfire/explosives (once per door per heist)
--   enemy.killed{ overkill = true, ... }          kill with an Overkill weapon
-- The interaction kinds come from the interacted object's class and are UNVERIFIED: the DEBUG tab lists every class
-- seen and the kind it got, so wrong ones can be fixed in hookdefs.lua (H.INTERACTIONS).
local Lib = require("achievements.lib")

local function kind(k) return function(p) return p.kind == k end end

return function(R)
    Lib.ladder(R, { prefix = "drills", unit = "drills", category = "Heist Tasks", event = "interaction.completed",
        thresholds = { 1, 10, 50, 150 }, filter = kind("drill"),
        names = { "Percussive Maintenance", "Drill Sergeant", "Mechanic", "Master Mechanic" },
        describe = function(g) return g == 1 and "Fix a jammed drill." or ("Fix " .. Lib.fmt(g) .. " jammed drills.") end })
    Lib.ladder(R, { prefix = "hacks", unit = "hacks", category = "Heist Tasks", event = "interaction.completed",
        thresholds = { 1, 10, 50, 150 }, filter = kind("hack"),
        names = { "Script Kiddie", "Hacker", "Netrunner", "Zero Day" },
        describe = function(g) return g == 1 and "Hack a computer." or ("Hack " .. Lib.fmt(g) .. " computers.") end })
    Lib.ladder(R, { prefix = "pagers", unit = "pagers", category = "Heist Tasks", event = "interaction.completed",
        thresholds = { 1, 10, 25, 100, 500 }, filter = kind("pager"),
        names = { "Everything's Fine", "False Alarm", "Smooth Talker", "Voice of Security", "Dispatcher" },
        describe = function(g) return g == 1 and "Answer a pager." or ("Answer " .. Lib.fmt(g) .. " pagers.") end })
    Lib.ladder(R, { prefix = "lockpicks", unit = "doors", category = "Heist Tasks", event = "interaction.completed",
        thresholds = { 1, 25, 100, 250 }, filter = kind("lockpick"),
        names = { "Pick and Choose", "Locksmith", "Skeleton Key", "No Door Can Hold Me" },
        describe = function(g) return g == 1 and "Lockpick a door." or ("Lockpick " .. Lib.fmt(g) .. " doors.") end })
    Lib.ladder(R, { prefix = "doors_shot", unit = "doors", category = "Heist Tasks", event = "door.shot",
        thresholds = { 1, 10, 50 },
        names = { "Knock Knock", "Doorbuster", "Who Needs Keys" },
        describe = function(g) return g == 1 and "Shoot a door open." or ("Shoot " .. Lib.fmt(g) .. " doors open.") end })
    Lib.ladder(R, { prefix = "safes", unit = "safes", category = "Heist Tasks", event = "interaction.completed",
        thresholds = { 1, 10, 50, 100 }, filter = kind("safe"),
        names = { "Safecracker", "Box Breaker", "Vault Hunter", "Nothing Is Safe" },
        describe = function(g) return g == 1 and "Open a safe." or ("Open " .. Lib.fmt(g) .. " safes.") end })
    Lib.ladder(R, { prefix = "trades", unit = "hostages", category = "Heist Tasks", event = "interaction.completed",
        thresholds = { 1, 5, 25, 100, 1000 }, filter = kind("trade"),
        names = { "Fair Exchange", "Negotiator", "Deal Maker", "Broker", "Human Resources" },
        describe = function(g) return g == 1 and "Trade a hostage." or ("Trade " .. Lib.fmt(g) .. " hostages.") end })
    Lib.ladder(R, { prefix = "overkill_kills", unit = "kills", category = "Combat", event = "enemy.killed",
        thresholds = { 10, 100, 500, 1000 }, filter = function(p) return p.overkill == true end,
        names = { "Overkill", "Overkill Is Underrated", "Big Guns", "Weapon of Mass Destruction" },
        describe = function(g) return "Kill " .. Lib.fmt(g) .. " enemies with Overkill weapons." end })
end
