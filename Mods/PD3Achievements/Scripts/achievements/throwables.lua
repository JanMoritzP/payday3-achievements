-- Throwables. Lethal ones: enemy.killed{ weapon = <id> } (same event as guns).
-- Non-lethal ones (flashbang, smoke): NEW event throwable.affected{ throwable = <id>, count = n }
-- where count = enemies stunned/blinded/slowed by one throw. Needs its own hook (phase 2).
local GOAL = 100

local LETHAL = {
    { id = "frag_grenade",   name = "Frag Grenade" },   -- may be called "HE Grenade" in game
    { id = "throwing_knife", name = "Throwing Knife" },
    { id = "shock_grenade",  name = "Shock Grenade" },  -- check: may be stun-only in your version, then move to NONLETHAL
}
local NONLETHAL = {
    { id = "flashbang",      name = "Flashbang",     verb = "Blind or stun" },
    { id = "smoke_grenade",  name = "Smoke Grenade", verb = "Catch" , tail = " in smoke" },
}

return function(R)
    local ids = {}
    for _, t in ipairs(LETHAL) do
        local id = "throwable_" .. t.id
        ids[id] = true
        R.define{ id = id, category = "Throwables", event = "enemy.killed", goal = GOAL,
            name = t.name .. " Specialist", description = "Kill " .. GOAL .. " enemies with the " .. t.name .. ".",
            filter = function(p) return p.weapon == t.id end }
    end
    for _, t in ipairs(NONLETHAL) do
        local id = "throwable_" .. t.id
        ids[id] = true
        R.define{ id = id, category = "Throwables", event = "throwable.affected", goal = GOAL,
            name = t.name .. " Specialist",
            description = t.verb .. " " .. GOAL .. " enemies" .. (t.tail or "") .. " with the " .. t.name .. ".",
            filter = function(p) return p.throwable == t.id end,
            amount = function(p) return p.count or 1 end }
    end
    R.define{ id = "throwable_all", category = "Throwables", event = "achievement.completed",
        goal = #LETHAL + #NONLETHAL, name = "Gadget Guru",
        description = "Earn every throwable specialist achievement.", filter = function(p) return ids[p.id] end }
end
