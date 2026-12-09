-- Tracks up to MAX achievements for display on the HUD (tab menu).
local Events   = require("core.events")
local Registry = require("core.registry")
local Progress = require("core.progress")

local Tracker = { MAX = 3, _ids = {}, _dirty = false }

function Tracker.list() return { table.unpack(Tracker._ids) } end

function Tracker.isTracked(id)
    for _, v in ipairs(Tracker._ids) do if v == id then return true end end
    return false
end

-- returns ok, reason
function Tracker.track(id)
    if not Registry.get(id) then return false, "unknown" end
    if Tracker.isTracked(id) then return true end
    local status = Progress.status(id)
    if status == "completed" or status == "blocked" then return false, status end
    if #Tracker._ids >= Tracker.MAX then return false, "full" end
    Tracker._ids[#Tracker._ids + 1] = id
    Tracker._dirty = true
    Events.emit("tracker.changed", {})
    return true
end

function Tracker.untrack(id)
    for i, v in ipairs(Tracker._ids) do
        if v == id then
            table.remove(Tracker._ids, i)
            Tracker._dirty = true
            Events.emit("tracker.changed", {})
            return true
        end
    end
    return false
end

function Tracker.toggle(id)
    if Tracker.isTracked(id) then Tracker.untrack(id); return true end
    return Tracker.track(id)
end

-- Completed achievements drop off the tracker automatically.
function Tracker.start()
    -- completed or newly blocked achievements leave the tracker, freeing the slot
    local function prune()
        for _, id in ipairs(Tracker.list()) do
            local st = Progress.status(id)
            if st == "completed" or st == "blocked" then Tracker.untrack(id) end
        end
    end
    Events.on("achievement.completed", prune)
end

function Tracker.export()
    local out = { table.unpack(Tracker._ids) }
    for _, id in ipairs(Tracker._saved or {}) do  -- keep ids whose extension hasn't loaded (yet)
        if not Registry.get(id) and #out < 16 then out[#out + 1] = id end
    end
    return out
end
-- Re-attach saved tracked ids that became valid (call after loading a late extension).
function Tracker.restore()
    for _, id in ipairs(Tracker._saved or {}) do
        local st = Registry.get(id) and Progress.status(id)
        if st and st ~= "completed" and st ~= "blocked" and not Tracker.isTracked(id) and #Tracker._ids < Tracker.MAX then
            Tracker._ids[#Tracker._ids + 1] = id
            Events.emit("tracker.changed", {})
        end
    end
end

function Tracker.import(ids)
    Tracker._saved = { table.unpack(ids or {}) }
    Tracker._ids = {}
    for _, id in ipairs(ids or {}) do
        local st = Registry.get(id) and Progress.status(id)
        if st and st ~= "completed" and st ~= "blocked" and #Tracker._ids < Tracker.MAX then Tracker._ids[#Tracker._ids + 1] = id end
    end
    Tracker._dirty = false
end
function Tracker.isDirty() return Tracker._dirty end
function Tracker.clearDirty() Tracker._dirty = false end
function Tracker.reset() Tracker._ids, Tracker._dirty, Tracker._saved = {}, false, nil end

return Tracker
