-- Progress engine: EVERY registered achievement collects progress on every
-- matching event, whether or not it is tracked.
local Events   = require("core.events")
local Registry = require("core.registry")

local Progress = { _data = {}, _listening = {}, _dirty = false }
-- _data[id] = { value = n, completed = bool, completedAt = os.time() }

local function entry(id)
    local e = Progress._data[id]
    if not e then e = { value = 0, completed = false }; Progress._data[id] = e end
    return e
end

function Progress.get(id)
    local e = entry(id)
    return e.value, Registry.get(id).goal, e.completed
end

function Progress.fraction(id)
    local v, g = Progress.get(id)
    return math.min(v / g, 1)
end

local function apply(def, payload)
    local e = entry(def.id)
    if e.completed then return end
    if def.filter and not def.filter(payload) then return end
    local n = def.amount and def.amount(payload) or payload.amount or 1
    local old = e.value
    if def.mode == "max" then e.value = math.max(e.value, n) else e.value = e.value + n end
    if e.value == old then return end
    Progress._dirty = true
    if e.value >= def.goal then
        e.value, e.completed, e.completedAt = def.goal, true, os.time()
        Events.emit("achievement.completed", { id = def.id })
    else
        Events.emit("achievement.progress", { id = def.id, value = e.value, goal = def.goal })
    end
end

-- Subscribe once per distinct game event; dispatch to all defs listening on it.
function Progress.start()
    for _, def in ipairs(Registry.list()) do
        if not Progress._listening[def.event] then
            Progress._listening[def.event] = true
            local ev = def.event
            Events.on(ev, function(payload)
                for _, d in ipairs(Registry.list()) do
                    if d.event == ev then apply(d, payload) end
                end
            end)
        end
    end
end

function Progress.export() return Progress._data end
function Progress.import(data) Progress._data = data or {}; Progress._dirty = false end
function Progress.isDirty() return Progress._dirty end
function Progress.clearDirty() Progress._dirty = false end
function Progress.reset() Progress._data, Progress._listening, Progress._dirty = {}, {}, false end

return Progress
