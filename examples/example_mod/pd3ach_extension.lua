-- Example: drop this file into Mods/<YourMod>/pd3ach_extension.lua
-- Achievements are namespaced automatically: "examplemod/boss_5". Ids you reference in requires/excludes
-- resolve to your own first, then to core ones (use "othermod/id" for another mod's).
return {
    modid = "examplemod", name = "Example Mod", api = 1,

    achievements = {
        -- data only: counts events named "examplemod.boss_killed" whose payload has boss = "foo"
        { id = "boss_5",  name = "Boss Slayer",  description = "Defeat Foo 5 times.", goal = 5,
          event = "examplemod.boss_killed", where = { boss = "foo" } },
        -- chain on your own achievement and on a core one
        { id = "boss_25", name = "Boss Nemesis", description = "Defeat bosses 25 times.", goal = 25,
          event = "examplemod.boss_killed", requires = { "boss_5", "heists_1" }, progressWhileLocked = true },
        -- sum a payload field; reacts to a CORE event too
        { id = "dmg", name = "Big Hitter", description = "Deal 10,000 damage.", goal = 10000,
          event = "examplemod.damage", amountFrom = "amount", category = "Example Mod" },
    },

    -- optional: code that runs inside PD3Achievements' Lua state (hooks, timers, custom events)
    setup = function(api)
        api.on("enemy.killed", function(p) if p.headshot then api.emit("examplemod.headshot_seen", {}) end end)
        -- RegisterHook(...) etc. work here too, you have the full UE4SS Lua API
    end,
}
