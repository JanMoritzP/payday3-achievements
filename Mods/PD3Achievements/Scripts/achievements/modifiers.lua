-- Run modifiers: finish heists under self-imposed rules (Only Pistol, No Overkill weapon, Hot Potato, ...).
-- Event: heist.completed, with the run facts game/hookdefs.lua collects during the mission (see game/events.lua):
--   weaponCats "pistol,revolver" · overkillUsed · explosiveUsed · civKills · trades · bagsCarried · maxBagCarry ·
--   skillPoints · teamShots
-- Every modifier needs POSITIVE evidence where the data could be missing (Only Pistol needs at least one pistol
-- kill, Hot Potato at least one carried bag, skill points must be readable), so a hook that never fires cannot
-- hand out achievements for free.
-- ADD A MODIFIER: add a row to MODS; the four standard achievements are generated.
local Lib    = require("achievements.lib")
local Heists = require("achievements.heists")

local RANK = { normal = 1, hard = 2, veryhard = 3, overkill = 4 }
local function atLeast(p, d) return (RANK[p.difficulty] or 0) >= RANK[d] end
local function cats(p)
    local list = {}
    for c in tostring(p.weaponCats or ""):gmatch("[^,]+") do list[#list + 1] = c end
    return list
end
local function only(allowed)
    return function(p)
        local list = cats(p)
        if #list == 0 then return false end
        for _, c in ipairs(list) do if not allowed[c] then return false end end
        return true
    end
end
local function loud(p) return p.stealth == false end
-- every modifier is a "the whole run" rule: a run the mod only saw part of (p.partial, mod restarted mid-heist) never counts
local function whole(f) return function(p) return not p.partial and f(p) end end

local MODS = {
    { id = "pistol", label = "Only Pistol", name = "Sidearm", rule = "using only pistols and revolvers",
      test = only({ pistol = true, revolver = true, dual = true }) },
    { id = "shotgun", label = "Only Shotgun", name = "Buckshot", rule = "using only shotguns",
      test = only({ shotgun = true }) },
    { id = "no_overkill", label = "No Overkill Weapon", name = "Old School", rule = "loud without calling in an Overkill weapon",
      test = function(p) return loud(p) and p.overkillUsed == false end },
    { id = "no_civ", label = "No Civ Kills", name = "Clean Hands", rule = "without killing a civilian",
      test = function(p) return p.civKills == 0 and p.civiliansAlive ~= false end },
    { id = "no_trade", label = "No Trading", name = "No Deals", rule = "loud without trading a hostage",
      test = function(p) return loud(p) and p.trades == 0 end },
    { id = "hot_potato", label = "Hot Potato", name = "Hot Potato", rule = "never holding a bag longer than 10 seconds",
      test = function(p) return (p.bagsCarried or 0) >= 1 and (p.maxBagCarry or 1e9) <= 10 end },
    { id = "no_explosives", label = "No Explosives", name = "No Fireworks", rule = "loud without explosives",
      test = function(p) return loud(p) and p.explosiveUsed == false end },
}

local SKILL_TIERS = { 40, 30, 20, 10, 0 }
local function skillsAtMost(x) return function(p) return type(p.skillPoints) == "number" and p.skillPoints <= x end end

for _, m in ipairs(MODS) do m.test = whole(m.test) end

local module = { MODS = MODS, SKILL_TIERS = SKILL_TIERS, skillsAtMost = skillsAtMost }

local known = {}
for _, h in ipairs(Heists.HEISTS) do known[h.id] = true end

return setmetatable(module, { __call = function(_, R)
    local CAT = "Modifiers"
    for _, m in ipairs(MODS) do
        local base = "mod_" .. m.id
        R.define{ id = base .. "_1", category = CAT, event = "heist.completed", goal = 1, name = m.name,
            description = "Complete a heist " .. m.rule .. ".", filter = m.test }
        R.define{ id = base .. "_10", category = CAT, event = "heist.completed", goal = 10, unit = "heists",
            name = m.name .. " Veteran", description = "Complete 10 heists " .. m.rule .. ".", filter = m.test,
            requires = { base .. "_1" }, progressWhileLocked = true }
        R.define{ id = base .. "_overkill", category = CAT, event = "heist.completed", goal = 1, name = m.name .. " on Overkill",
            description = "Complete a heist on Overkill " .. m.rule .. ".",
            filter = function(p) return atLeast(p, "overkill") and m.test(p) end }
        R.define{ id = base .. "_all", category = CAT, event = "heist.completed", goal = #Heists.HEISTS, unit = "heists",
            distinct = "heist", name = m.name .. " Tour", description = "Complete every heist " .. m.rule .. ".",
            filter = function(p) return known[p.heist] and m.test(p) end }
    end
    -- Only X skill points (any heist). Skill points cannot be read yet: these wait for a hook (DEBUG tab).
    for _, x in ipairs(SKILL_TIERS) do
        R.define{ id = "mod_skills_" .. x, category = CAT, event = "heist.completed", goal = 1,
            name = x == 0 and "Unskilled Labor" or ("Lightweight " .. x),
            description = x == 0 and "Complete a heist with no skill points equipped."
                or ("Complete a heist with at most " .. x .. " skill points."),
            filter = whole(skillsAtMost(x)) }
    end
    -- Combinations
    R.define{ id = "mod_combo_purist", category = CAT, event = "heist.completed", goal = 1, name = "Purist",
        description = "Complete a heist on Overkill using only pistols, without Overkill weapon or explosives.",
        filter = function(p) return atLeast(p, "overkill") and MODS[1].test(p) and p.overkillUsed == false and p.explosiveUsed == false end }
    R.define{ id = "mod_combo_saint", category = CAT, event = "heist.completed", goal = 1, name = "Saint",
        description = "Complete a loud heist on Very Hard or above: no civilian kills, no trades, never downed.",
        filter = whole(function(p) return loud(p) and atLeast(p, "veryhard") and p.civKills == 0 and p.trades == 0 and (p.downs or 1) == 0 end) }
    R.define{ id = "mod_combo_silent", category = CAT, event = "heist.completed", goal = 1, name = "Not a Single Shot",
        description = "Complete a heist on Overkill without anyone in the crew firing a shot.",
        filter = whole(function(p) return atLeast(p, "overkill") and p.teamShots == 0 end) }
end })
