-- Heist achievements. Event: heist.completed{ heist, difficulty, stealth, solo, downs, duration }
--   heist:      id from HEISTS below      difficulty: "normal"|"hard"|"veryhard"|"overkill"
--   stealth:    true if finished without the alarm   solo: no other players   downs: times downed
-- ADD NEW HEISTS HERE (one line each); all families below regenerate automatically.
local Lib = require("achievements.lib")

local HEISTS = {
    { id = "no_rest_for_the_wicked", name = "No Rest for the Wicked" },
    { id = "road_rage",              name = "Road Rage" },
    { id = "dirty_ice",              name = "Dirty Ice" },
    { id = "rock_the_cradle",        name = "Rock the Cradle" },
    { id = "under_the_surphaze",     name = "Under the Surphaze" },
    { id = "gold_and_sharke",        name = "Gold & Sharke" },
    { id = "99_boxes",               name = "99 Boxes" },
    { id = "touch_the_sky",          name = "Touch the Sky" },
}
local DIFFS = {
    { id = "normal",   name = "Normal" },
    { id = "hard",     name = "Hard" },
    { id = "veryhard", name = "Very Hard" },
    { id = "overkill", name = "Overkill" },
}

local function is(heist, extra)
    return function(p) return p.heist == heist and (not extra or extra(p)) end
end

return function(R)
    -- Totals
    Lib.ladder(R, { prefix = "heists", unit = "heists", category = "Heists", event = "heist.completed", title = "Pro",
        thresholds = { 1, 5, 10, 25, 50, 100, 250 },
        names = { "First Job", "Getting the Hang of It", "Seasoned Crook", "Career Criminal", "Crime Boss", "Legend of the Underworld", "Heist Machine" },
        describe = function(g) return "Complete " .. Lib.fmt(g) .. (g == 1 and " heist." or " heists.") end })
    Lib.ladder(R, { prefix = "stealth_total", unit = "heists", category = "Heists", event = "heist.completed", title = "Ghost",
        thresholds = { 1, 5, 10, 25, 50 },
        names = { "Quiet Entrance", "Shadow", "Ghost", "Phantom", "Unseen" },
        filter = function(p) return p.stealth == true end,
        describe = function(g) return "Complete " .. g .. " heists without raising the alarm." end })
    Lib.ladder(R, { prefix = "loud_total", unit = "heists", category = "Heists", event = "heist.completed", title = "Loud",
        thresholds = { 1, 5, 10, 25, 50 },
        names = { "Door Kicker", "Noise Complaint", "Guns Blazing", "Shock and Awe", "Wrecking Crew" },
        filter = function(p) return p.stealth == false end,
        describe = function(g) return "Complete " .. g .. " heists loud." end })

    -- Per heist
    for _, h in ipairs(HEISTS) do
        local cat = "Heist: " .. h.name
        for _, d in ipairs(DIFFS) do
            R.define{ id = "clear_" .. h.id .. "_" .. d.id, category = cat, event = "heist.completed", goal = 1,
                name = h.name .. " (" .. d.name .. ")", description = "Complete " .. h.name .. " on " .. d.name .. ".",
                filter = is(h.id, function(p) return p.difficulty == d.id end) }
        end
        R.define{ id = "stealth_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = h.name .. ": Ghost", description = "Complete " .. h.name .. " without raising the alarm.",
            filter = is(h.id, function(p) return p.stealth == true end) }
        R.define{ id = "flawless_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = h.name .. ": Flawless", description = "Complete " .. h.name .. " without going down.",
            filter = is(h.id, function(p) return (p.downs or 0) == 0 end) }
        R.define{ id = "solo_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = h.name .. ": Lone Wolf", description = "Complete " .. h.name .. " solo.",
            filter = is(h.id, function(p) return p.solo == true end) }
        Lib.ladder(R, { prefix = "runs_" .. h.id, unit = "runs", category = cat, event = "heist.completed", title = h.name,
            thresholds = { 5, 15, 50 },
            names = { h.name .. ": Regular", h.name .. ": Veteran", h.name .. ": Master" },
            filter = is(h.id),
            describe = function(g) return "Complete " .. h.name .. " " .. g .. " times." end })
    end

    -- Meta: clear every heist on a difficulty (counts distinct per-heist clears)
    local all = {}
    for _, d in ipairs(DIFFS) do
        local set = {}
        for _, h in ipairs(HEISTS) do
            set["clear_" .. h.id .. "_" .. d.id] = true
            all["clear_" .. h.id .. "_" .. d.id] = true
        end
        R.define{ id = "all_" .. d.id, category = "Heist Master", event = "achievement.completed", goal = #HEISTS, unit = "heists",
            name = "Master of " .. d.name, description = "Complete every heist on " .. d.name .. ".",
            filter = function(p) return set[p.id] end }
    end
    R.define{ id = "all_everything", category = "Heist Master", event = "achievement.completed", goal = #HEISTS * #DIFFS,
        name = "Grand Slam", description = "Complete every heist on every difficulty.",
        filter = function(p) return all[p.id] end }
    local ghosts = {}
    for _, h in ipairs(HEISTS) do ghosts["stealth_" .. h.id] = true end
    R.define{ id = "all_ghost", category = "Heist Master", event = "achievement.completed", goal = #HEISTS,
        name = "Not a Sound", description = "Earn the Ghost achievement on every heist.",
        filter = function(p) return ghosts[p.id] end }
end
