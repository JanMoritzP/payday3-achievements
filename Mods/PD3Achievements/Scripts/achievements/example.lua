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
end
