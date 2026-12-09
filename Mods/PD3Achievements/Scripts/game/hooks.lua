-- Bridges Payday 3 gameplay to mod events. THIS IS THE GAME-SPECIFIC LAYER.
-- Every function path below is a PLACEHOLDER GUESS: confirm real class/function
-- names with UE4SS's Live View / object dump (PLAN.md phase 2) before relying on them.
local Events = require("core.events")

local Hooks = {}

local function try(path, pre, post)
    local ok, err = pcall(RegisterHook, path, pre, post)
    if not ok then print("[PD3Ach] hook failed (check path): " .. path .. " -> " .. tostring(err)) end
end

function Hooks.install()
    -- TODO verify each path. Example shape only:
    -- try("/Script/Starbreeze.SBZHealthComponent:OnDeath", function(self, ...) end,
    --     function(self, ...) Events.emit("enemy.killed", { headshot = false }) end)
    -- try("/Script/Starbreeze.<HeistClass>:OnHeistCompleted", nil,
    --     function() Events.emit("heist.completed", {}) end)
    -- try("/Script/Starbreeze.<LootClass>:OnSecured", nil,
    --     function() Events.emit("loot.secured", { value = 0 }) end)
    print("[PD3Ach] hooks.install(): no real hooks wired yet")
end

-- Debug helper: simulate game events from the UE4SS console / hotkeys.
function Hooks.simulate(name, payload) Events.emit(name, payload) end

return Hooks
