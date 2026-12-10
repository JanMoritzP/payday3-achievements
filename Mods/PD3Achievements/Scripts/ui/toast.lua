-- In-game progress popups (pure logic, injected clock). Rules:
--   * tracked achievement: pops up on every progress change (throttled to once per THROTTLE s)
--   * untracked achievement: only when it crosses 25 / 50 / 75 %  (it still collects progress silently)
--   * completion: always, for longer
-- At most MAX are visible; a newer popup for the same achievement replaces the old one.
local Events   = require("core.events")
local Progress = require("core.progress")
local Tracker  = require("core.tracker")
local VM       = require("ui.viewmodel")

local Toast = { MAX = 3, DURATION = 4, DURATION_DONE = 6, THROTTLE = 1.0,
                MILESTONES = { 0.25, 0.5, 0.75 }, _items = {}, _last = {}, _now = os.clock }

local function push(id, kind, now, duration, note)
    for i, it in ipairs(Toast._items) do if it.id == id then table.remove(Toast._items, i); break end end
    Toast._items[#Toast._items + 1] = { id = id, kind = kind, expires = now + duration, note = note }
    while #Toast._items > Toast.MAX do table.remove(Toast._items, 1) end
    Events.emit("toast.changed", {})
end

local function crossedMilestone(p)
    local old, new = (p.old or 0) / p.goal, p.value / p.goal
    for _, m in ipairs(Toast.MILESTONES) do if old < m and new >= m then return true end end
    return false
end

-- Non-achievement popup (debug / info). bar: optional fraction 0..1 shown as a progress bar.
function Toast.notify(key, title, text, bar, duration)
    local row = { id = "note:" .. key, name = title, text = text or "", value = text or "", note = nil,
                  showBar = bar ~= nil, fraction = bar or 0, status = "toast", completed = false }
    push(row.id, "note", Toast._now(), duration or Toast.DURATION, row)
end

function Toast.start(now)
    Toast._now = now or os.clock
    Events.on("achievement.progress", function(p)
        if Progress.status(p.id) ~= "active" then return end
        local t = Toast._now()
        if Tracker.isTracked(p.id) then
            if t - (Toast._last[p.id] or -1e9) < Toast.THROTTLE then return end
            Toast._last[p.id] = t
            push(p.id, "progress", t, Toast.DURATION)
        elseif crossedMilestone(p) then
            push(p.id, "progress", t, Toast.DURATION)
        end
    end)
    Events.on("achievement.completed", function(p) push(p.id, "completed", Toast._now(), Toast.DURATION_DONE) end)
    -- debug aid: every hook that fires for the first time ever (see game/hooklog.lua)
    Events.on("hook.collected", function(p)
        Toast.notify("hook:" .. p.event .. p.path, "Hook collected: " .. p.event,
            string.format("%s   (%d / %d)", p.short, p.count, p.total), p.total > 0 and p.count / p.total or nil, 5)
    end)
end

-- Rows for the renderer (fresh numbers each call), newest last. Expired popups are dropped.
function Toast.active(now)
    now = now or Toast._now()
    local keep, out = {}, {}
    for _, it in ipairs(Toast._items) do
        if it.expires > now then
            keep[#keep + 1] = it
            local row = it.note or VM.row(it.id, true)
            row.kind = it.kind
            out[#out + 1] = row
        end
    end
    Toast._items = keep
    return out
end

function Toast.reset() Toast._items, Toast._last = {}, {} end
return Toast
