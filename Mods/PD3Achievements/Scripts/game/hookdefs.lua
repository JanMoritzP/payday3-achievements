-- Declarative mapping: game function -> mod event. THIS FILE is what phase 2 fills in from in-game discovery.
--
-- Entry:
--   event      mod event emitted (see achievements/*.lua: enemy.killed, heist.completed, loot.secured, ...)
--   candidates ordered list; ALL that resolve are hooked (game updates rename things, so keep fallbacks)
--       path    "/Script/<Module>.<Class>:<Function>"  (exactly as `discover` prints it)
--       when    "post" (default, after the game ran the function) or "pre"
--       extract function(self, ...) -> payload table | nil.  nil = do not emit (e.g. not the local player).
--               Params are already unwrapped. Must not throw (it is pcall'd; errors are logged).
--
-- Status: NO candidates verified yet. Workflow to fill them in:
--   1. In game press F10 (scan) -> Mods/PD3Achievements/discovery.txt lists candidate functions per keyword.
--   2. Press F11 to start tracing those, do the thing (kill an enemy, finish a heist...), press F11 again:
--      trace.txt shows which functions fired, how often and with which argument types.
--   3. Copy the right path into `candidates` below and write `extract`.
local H = {}

H.defs = {
    { event = "enemy.killed",    candidates = {
        -- { path = "/Script/???.???:OnDeath", when = "post",
        --   extract = function(self, ...) return { headshot = false } end },
    } },
    { event = "kill.streak",     candidates = {} },  -- usually derived in Lua from enemy.killed, see derived.lua
    { event = "heist.completed", candidates = {} },
    { event = "loot.secured",    candidates = {} },
}

-- Keywords used by discover/trace to find relevant classes & functions.
H.keywords = { "Death", "Kill", "Die", "Heist", "Mission", "Objective", "Loot", "Secure", "Bag",
               "Payout", "Complete", "Success", "Fail", "Down", "Revive", "Headshot" }

return H
