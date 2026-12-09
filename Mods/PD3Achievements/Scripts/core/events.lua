-- Minimal pub/sub. Game hooks emit events; the progress engine listens.
local Events = { _handlers = {} }

function Events.on(name, fn)
    local list = Events._handlers[name] or {}
    Events._handlers[name] = list
    list[#list + 1] = fn
end

-- payload is a plain table, e.g. { amount = 1, enemy = "Cop" }
function Events.emit(name, payload)
    payload = payload or {}
    for _, fn in ipairs(Events._handlers[name] or {}) do
        local ok, err = pcall(fn, payload, name)
        if not ok then print("[PD3Ach] handler error on '" .. name .. "': " .. tostring(err)) end
    end
end

function Events.reset() Events._handlers = {} end

return Events
