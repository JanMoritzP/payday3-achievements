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

-- Status is DERIVED from completions, so it never needs saving and can't desync:
--   "completed"  done
--   "blocked"    an excluded partner completed, or a prerequisite is blocked -> can never complete
--   "locked"     some prerequisite not completed yet
--   "active"     free to progress
-- Returns status, info where info = list of ids responsible (missing prereqs / blockers).
function Progress.status(id, _seen)
    local e = Progress._data[id]
    if e and e.completed then return "completed", {} end
    local def = Registry.get(id)
    local blockers = {}
    for _, x in ipairs(Registry.excludedWith(id)) do
        local xe = Progress._data[x]
        if xe and xe.completed then blockers[#blockers + 1] = x end
    end
    local missing = {}
    for _, r in ipairs(def.requires) do
        local st = Progress.status(r)
        if st == "blocked" then blockers[#blockers + 1] = r
        elseif st ~= "completed" then missing[#missing + 1] = r end
    end
    if #blockers > 0 then return "blocked", blockers end
    if #missing > 0 then return "locked", missing end
    return "active", {}
end

local function complete(def)
    local e = entry(def.id)
    e.value, e.completed, e.completedAt = def.goal, true, os.time()
    Progress._dirty = true
    Events.emit("achievement.completed", { id = def.id })
end

-- status is a snapshot taken BEFORE the event was applied to any achievement, so the result
-- doesn't depend on definition order (the event that completes a prerequisite never counts
-- toward its dependents).
local function apply(def, payload, status)
    local e = entry(def.id)
    if e.completed then return end
    if status == "blocked" then return end
    if status == "locked" and not def.progressWhileLocked then return end
    if def.filter and not def.filter(payload) then return end
    local n = def.amount and def.amount(payload) or payload.amount or 1
    local old = e.value
    if def.mode == "max" then e.value = math.max(e.value, n) else e.value = e.value + n end
    e.value = math.min(e.value, def.goal)
    if e.value == old then return end
    Progress._dirty = true
    if e.value >= def.goal then
        -- Completion uses the LIVE status: a prerequisite may have completed earlier in this same
        -- dispatch (after the snapshot), in which case the banked progress completes right now.
        if Progress.status(def.id) == "active" then complete(def) end
    else
        Events.emit("achievement.progress", { id = def.id, value = e.value, goal = def.goal, old = old })
    end
end

-- When something completes: unlock dependents whose banked progress already reached the goal,
-- and tell listeners which achievements just became blocked.
local function onCompleted(p)
    for _, def in ipairs(Registry.list()) do
        local e = entry(def.id)
        if not e.completed and Progress.status(def.id) == "active" then
            for _, r in ipairs(def.requires) do
                if r == p.id then
                    Events.emit("achievement.unlocked", { id = def.id })
                    if e.value >= def.goal then complete(def) end
                    break
                end
            end
        end
    end
    for _, x in ipairs(Registry.excludedWith(p.id)) do
        if Progress.status(x) == "blocked" and not entry(x).completed then
            Events.emit("achievement.blocked", { id = x, by = p.id })
        end
    end
end

-- Subscribe once per distinct game event; dispatch to all defs listening on it.
function Progress.start()
    if not Progress._chainHooked then
        Progress._chainHooked = true
        Events.on("achievement.completed", onCompleted)
    end
    for _, def in ipairs(Registry.list()) do
        if not Progress._listening[def.event] then
            Progress._listening[def.event] = true
            local ev = def.event
            Events.on(ev, function(payload)
                local matching, snap = {}, {}
                for _, d in ipairs(Registry.list()) do
                    if d.event == ev then matching[#matching + 1] = d; snap[d.id] = Progress.status(d.id) end
                end
                for _, d in ipairs(matching) do apply(d, payload, snap[d.id]) end
            end)
        end
    end
end

function Progress.export() return Progress._data end
function Progress.import(data) Progress._data = data or {}; Progress._dirty = false end
function Progress.isDirty() return Progress._dirty end
function Progress.clearDirty() Progress._dirty = false end
function Progress.reset() Progress._data, Progress._listening, Progress._dirty, Progress._chainHooked = {}, {}, false, nil end

return Progress
