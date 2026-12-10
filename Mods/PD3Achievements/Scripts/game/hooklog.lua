-- Hook collection: remembers (across sessions) which game hooks have ever fired, so you can watch coverage grow.
-- The first time a hook fires, it emits "hook.collected" -> a popup ("Hook collected: enemy.killed  4 / 11").
local Events  = require("core.events")
local Storage = require("core.storage")

local HookLog = { seen = {}, total = 0, path = nil, dirty = false, _clock = os.clock }

-- defs: hookdefs list; counts every candidate path as one collectible hook.
function HookLog.init(defs, path)
    HookLog.path, HookLog.total = path, 0
    for _, def in ipairs(defs) do HookLog.total = HookLog.total + #def.candidates end
    local saved = path and Storage.load(path)
    HookLog.seen = (saved and saved.seen) or {}
end

function HookLog.key(event, path) return event .. " | " .. path end

function HookLog.count()
    local n = 0
    for _ in pairs(HookLog.seen) do n = n + 1 end
    return n
end

-- Called on every hook fire; only the first one ever per hook does anything.
function HookLog.fired(event, path)
    local k = HookLog.key(event, path)
    if HookLog.seen[k] then return false end
    HookLog.seen[k] = { first = os.date("%Y-%m-%d %H:%M:%S") }
    HookLog.dirty = true
    local short = path:match("%.([%w_]+:[%w_]+)$") or path
    Events.emit("hook.collected", { event = event, path = path, short = short,
                                    count = HookLog.count(), total = HookLog.total })
    return true
end

function HookLog.save()
    if not (HookLog.dirty and HookLog.path) then return end
    if Storage.save(HookLog.path, { seen = HookLog.seen }) then HookLog.dirty = false end
end

function HookLog.reset() HookLog.seen, HookLog.total, HookLog.dirty = {}, 0, false end

return HookLog
