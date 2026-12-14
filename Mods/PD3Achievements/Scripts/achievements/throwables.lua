-- Throwables. Lethal ones: enemy.killed{ weapon = <id> } (same event as guns).
-- Non-lethal ones (flashbang, smoke): NEW event throwable.affected{ throwable = <id>, count = n }
-- where count = enemies stunned/blinded/slowed by one throw. Needs its own hook (phase 2).
local GOAL = 100

local LETHAL = {
    { id = "frag_grenade",   name = "Frag Grenade" },   -- may be called "HE Grenade" in game
    { id = "throwing_knife", name = "Throwing Knife" },
    { id = "gs50_mine",      name = "GS-50 Mine" },          -- wiki list 2026-12-10
    { id = "studsgranat_s18", name = "Studsgranat S18" },    -- wiki list 2026-12-10
    { id = "tomahawk",       name = "Tomahawk" },            -- wiki list 2026-12-10
    { id = "shock_grenade",  name = "Shock Grenade" },  -- check: may be stun-only in your version, then move to NONLETHAL
}
local NONLETHAL = {
    { id = "flashbang",      name = "Flashbang",     verb = "Blind or stun" },
    { id = "smoke_grenade",  name = "Smoke Grenade", verb = "Catch" , tail = " in smoke" },
}

local function define(R)
    local ids, count = {}, 0
    -- Skills let stun/smoke grenades kill too: small 20-kill achievements (counted via enemy.killed).
    for _, t in ipairs({ { id = "shock_grenade", name = "Shock Grenade", title = "Shocking Results" },
                         { id = "smoke_grenade", name = "Smoke Grenade", title = "Smoke Screen Assassin" } }) do
        local id = "throwable_" .. t.id .. "_kills20"
        ids[id], count = true, count + 1
        R.define{ id = id, category = "Throwables", event = "enemy.killed", goal = 20, unit = "kills", name = t.title,
            description = "Kill 20 enemies with the " .. t.name .. ".",
            filter = function(p) return p.weapon == t.id end }
    end
    for _, t in ipairs(LETHAL) do
        local id = "throwable_" .. t.id
        ids[id], count = true, count + 1
        R.define{ id = id, category = "Throwables", event = "enemy.killed", goal = GOAL, unit = "kills",
            name = t.name .. " Specialist", description = "Kill " .. GOAL .. " enemies with the " .. t.name .. ".",
            filter = function(p) return p.weapon == t.id end,
            -- the shock grenade's 100-kill tier builds on its 20-kill one (counts from the start)
            requires = t.id == "shock_grenade" and { "throwable_shock_grenade_kills20" } or nil,
            progressWhileLocked = true }
    end
    for _, t in ipairs(NONLETHAL) do
        local id = "throwable_" .. t.id
        ids[id], count = true, count + 1
        R.define{ id = id, category = "Throwables", event = "throwable.affected", goal = GOAL, unit = "enemies",
            name = t.name .. " Specialist",
            description = t.verb .. " " .. GOAL .. " enemies" .. (t.tail or "") .. " with the " .. t.name .. ".",
            filter = function(p) return p.throwable == t.id end,
            amount = function(p) return p.count or 1 end }
    end
    R.define{ id = "throwable_all", category = "Throwables", event = "achievement.completed",
        goal = count, name = "Gadget Guru",
        description = "Earn every throwable specialist achievement.", filter = function(p) return ids[p.id] end }
end

return setmetatable({ LETHAL = LETHAL, NONLETHAL = NONLETHAL }, { __call = function(_, R) return define(R) end })
