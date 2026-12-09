-- Example custom achievements. Copy this file, add your own, register it in main.lua.
return function(R)
    R.define{ id = "kills_100", name = "Warming Up", category = "Combat",
        description = "Kill 100 enemies.", goal = 100, event = "enemy.killed" }

    R.define{ id = "headshots_50", name = "Right Between the Eyes", category = "Combat",
        description = "Get 50 headshot kills.", goal = 50, event = "enemy.killed",
        filter = function(p) return p.headshot == true end }

    R.define{ id = "kill_streak_10", name = "On a Roll", category = "Combat",
        description = "Reach a 10 kill streak.", goal = 10, event = "kill.streak",
        mode = "max", amount = function(p) return p.streak end }

    R.define{ id = "heists_5", name = "Pro Thief", category = "Heists",
        description = "Complete 5 heists.", goal = 5, event = "heist.completed" }

    R.define{ id = "cash_1m", name = "Millionaire", category = "Heists",
        description = "Steal $1,000,000 in loot.", goal = 1000000, event = "loot.secured",
        amount = function(p) return p.value or 0 end }

    -- Chain: tier II only counts kills made AFTER tier I is done (default behaviour).
    R.define{ id = "kills_500", name = "Hardened", category = "Combat",
        description = "Kill 400 more enemies after Warming Up.", goal = 400, event = "enemy.killed",
        requires = { "kills_100" } }

    -- Cumulative tier: counts from the start, completes the moment its prerequisite is done.
    R.define{ id = "heists_25", name = "Career Criminal", category = "Heists",
        description = "Complete 25 heists in total.", goal = 25, event = "heist.completed",
        requires = { "heists_5" }, progressWhileLocked = true }

    -- Mutually exclusive: finishing one permanently blocks the other.
    R.define{ id = "stealth_5", name = "Ghost", category = "Playstyle",
        description = "Complete 5 heists without being detected (blocks Loud Legend).",
        goal = 5, event = "heist.completed",
        filter = function(p) return p.stealth == true end, excludes = { "loud_5" } }
    R.define{ id = "loud_5", name = "Loud Legend", category = "Playstyle",
        description = "Complete 5 heists loud (blocks Ghost).", goal = 5, event = "heist.completed",
        filter = function(p) return p.stealth == false end }

    -- Meta achievement fed by the mod's own events.
    R.define{ id = "meta_3", name = "Completionist I", category = "Meta",
        description = "Complete 3 achievements.", goal = 3, event = "achievement.completed" }
end
