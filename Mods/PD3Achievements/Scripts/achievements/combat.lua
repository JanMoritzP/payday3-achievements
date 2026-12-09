-- Combat achievements. Events: enemy.killed{headshot,enemyType,weapon}, kill.streak{streak},
-- player.revived, player.downed
local Lib = require("achievements.lib")

-- ENEMY TYPES: ids must match what hookdefs' extract() puts in payload.enemyType. Unverified names:
-- confirm/edit after the in-game discovery session.
local ENEMY_TYPES = {
    { key = "sniper", label = "Snipers" },
    { key = "shield", label = "Shields" },
    { key = "taser",  label = "Tasers" },
    { key = "cloaker", label = "Cloakers" },
    { key = "dozer",  label = "Dozers" },
    { key = "medic",  label = "Medics" },
}

return function(R)
    Lib.ladder(R, { prefix = "kills", unit = "kills", category = "Combat", event = "enemy.killed", title = "Enforcer",
        thresholds = { 100, 250, 500, 1000, 2500, 5000, 10000 },
        names = { "Rookie", "Gun for Hire", "Trigger Happy", "Body Count", "Menace", "One-Man Army", "Unstoppable" },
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
        thresholds = { 5, 25, 100, 250 },
        names = { "Helping Hand", "Field Medic", "Guardian Angel", "No Man Left Behind" },
        describe = function(g) return "Revive teammates " .. Lib.fmt(g) .. " times." end })

    Lib.ladder(R, { prefix = "downs", unit = "downs", category = "Combat", event = "player.downed", title = "Fallen",
        thresholds = { 10, 50, 150 },
        names = { "Face Down", "Frequent Flyer", "Floor Inspector" },
        describe = function(g) return "Go down " .. Lib.fmt(g) .. " times. (It happens.)" end })
end
