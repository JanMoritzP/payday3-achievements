-- Resolver: turns hookdefs into live RegisterHook calls, retrying while classes load.
local Events = require("core.events")
local HookLog = require("game.hooklog")
local GT = require("game.gamethread")
local Collect = require("game.collect")

local Hooks = { registered = {}, pending = {}, _installed = {} }

local function wrap(ue, def, cand)
    return function(self, ...)
        pcall(HookLog.fired, def.event, cand.path)   -- first fire ever -> "hook collected" popup
        pcall(GT.pump)                               -- we are on the game thread: let the UI tick if it is due
        local args, n = { ue.unwrap(self) }, select("#", ...)
        local raw = { ... }
        for i = 1, n do args[i + 1] = ue.unwrap(raw[i]) end
        pcall(Collect.call, cand.path, "hook", args, n + 1)   -- wiki / DEBUG tab: signature, arguments, where it fired
        local ok, payload = pcall(cand.extract or function() return {} end, table.unpack(args, 1, n + 1))
        if not ok then ue.log("extract error for " .. def.event .. ": " .. tostring(payload)); return end
        if payload then
            pcall(Collect.event, def.event, payload)
            Events.emit(def.event, payload)
        end
    end
end

-- Try every not-yet-hooked candidate. Returns number newly hooked.
function Hooks.tryInstall(defs, ue)
    local n = 0
    Hooks.pending = {}
    for _, def in ipairs(defs) do
        for _, cand in ipairs(def.candidates) do
            local key = def.event .. "|" .. cand.path .. "|" .. (cand.when or "post")
            if not Hooks._installed[key] then
                local cb = wrap(ue, def, cand)
                local pre, post
                if cand.when == "pre" then pre = cb else post = cb end
                local ok, err = pcall(ue.registerHook, cand.path, pre, post)
                if ok then
                    Hooks._installed[key] = true
                    Hooks.registered[#Hooks.registered + 1] = { event = def.event, path = cand.path }
                    n = n + 1
                    ue.log("hooked " .. cand.path .. " -> " .. def.event)
                else
                    Hooks.pending[#Hooks.pending + 1] = { event = def.event, path = cand.path, err = tostring(err) }
                end
            end
        end
    end
    return n
end

-- Events that have no candidate at all, or none hooked yet.
function Hooks.report(defs)
    local hooked, lines = {}, {}
    for _, r in ipairs(Hooks.registered) do hooked[r.event] = (hooked[r.event] or 0) + 1 end
    for _, def in ipairs(defs) do
        local state = hooked[def.event] and ("OK (" .. hooked[def.event] .. " hook)")
            or (#def.candidates == 0 and "UNMAPPED (no candidates in hookdefs.lua)" or "WAITING (path not resolvable yet)")
        lines[#lines + 1] = string.format("%-18s %s", def.event, state)
    end
    return lines
end

-- Install now, then retry every `interval` ms for up to `timeout` ms (classes load per level).
function Hooks.install(defs, ue, loopAsync, interval, timeout)
    Hooks.tryInstall(defs, ue)
    if loopAsync and #Hooks.pending > 0 and not Hooks._looping then
        Hooks._looping = true
        local elapsed, ticks = 0, 0
        loopAsync(interval or 5000, function()
            elapsed, ticks = elapsed + (interval or 5000), ticks + 1
            local n = Hooks.tryInstall(defs, ue)
            if n > 0 then for _, l in ipairs(Hooks.report(defs)) do ue.log(l) end end
            if ticks % 12 == 1 and #Hooks.pending > 0 then   -- about once a minute: say why it is still waiting
                ue.log(string.format("hook retry #%d: %d still pending, e.g. %s: %s", ticks, #Hooks.pending,
                    Hooks.pending[1].path, Hooks.pending[1].err))
            end
            local stop = #Hooks.pending == 0 or elapsed >= (timeout or 600000)
            if stop then Hooks._looping = false end
            return stop  -- true stops the loop
        end)
    end
    for _, l in ipairs(Hooks.report(defs)) do ue.log(l) end
end

-- Retry from any thread that is known to work (key press, level-load hook). Logs only when something changed.
function Hooks.retry(defs, ue, why)
    if #Hooks.pending == 0 and #Hooks.registered > 0 then return 0 end
    local n = Hooks.tryInstall(defs, ue)
    ue.log(string.format("hook retry (%s): %d newly hooked, %d pending", why or "?", n, #Hooks.pending))
    if n > 0 then for _, l in ipairs(Hooks.report(defs)) do ue.log(l) end end
    return n
end

-- Debug helper: simulate game events from hotkeys / console.
function Hooks.simulate(name, payload) Events.emit(name, payload) end

function Hooks.reset() Hooks.registered, Hooks.pending, Hooks._installed, Hooks._looping = {}, {}, {}, false end

return Hooks
