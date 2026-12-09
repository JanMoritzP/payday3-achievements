-- Resolver: turns hookdefs into live RegisterHook calls, retrying while classes load.
local Events = require("core.events")

local Hooks = { registered = {}, pending = {}, _installed = {} }

local function wrap(ue, def, cand)
    return function(self, ...)
        local args = { ue.unwrap(self) }
        for _, a in ipairs({ ... }) do args[#args + 1] = ue.unwrap(a) end
        local ok, payload = pcall(cand.extract or function() return {} end, table.unpack(args))
        if not ok then ue.log("extract error for " .. def.event .. ": " .. tostring(payload)); return end
        if payload then Events.emit(def.event, payload) end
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
    if loopAsync and #Hooks.pending > 0 then
        local elapsed = 0
        loopAsync(interval or 5000, function()
            elapsed = elapsed + (interval or 5000)
            Hooks.tryInstall(defs, ue)
            return #Hooks.pending == 0 or elapsed >= (timeout or 600000)  -- true stops the loop
        end)
    end
    for _, l in ipairs(Hooks.report(defs)) do ue.log(l) end
end

-- Debug helper: simulate game events from hotkeys / console.
function Hooks.simulate(name, payload) Events.emit(name, payload) end

function Hooks.reset() Hooks.registered, Hooks.pending, Hooks._installed = {}, {}, {} end

return Hooks
