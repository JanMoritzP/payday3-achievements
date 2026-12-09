-- Pure view-models (no UE types). Renderers consume these, so logic is testable.
local Registry = require("core.registry")
local Progress = require("core.progress")
local Tracker  = require("core.tracker")
local Format   = require("core.format")

local VM = {}

local function names(ids)
    local out = {}
    for _, id in ipairs(ids) do out[#out + 1] = Registry.get(id).name end
    return out
end

-- One achievement as plain data. compact = shorter numbers for the HUD.
function VM.row(def, compact)
    if type(def) == "string" then def = Registry.get(def) end
    local v, g, done = Progress.get(def.id)
    local status, who = Progress.status(def.id)
    local note
    if status == "locked" then note = "Requires: " .. table.concat(names(who), ", ")
    elseif status == "blocked" then note = "Unavailable (blocked by: " .. table.concat(names(who), ", ") .. ")" end

    local showBar = g > 1                      -- single-step achievements have nothing to fill
    local fraction = Progress.fraction(def.id)
    local text
    if not showBar then
        text = done and "Completed" or "Incomplete"
    else
        text = Format.value(v, def.format, compact) .. " / " .. Format.value(g, def.format, compact)
        if def.unit and not compact then text = text .. " " .. def.unit end
    end
    return {
        id = def.id, name = def.name, category = def.category,
        description = (def.hidden and not done) and "???" or def.description,
        status = status, note = note, canTrack = status == "active" or status == "locked",
        value = v, goal = g, completed = done, tracked = Tracker.isTracked(def.id),
        showBar = showBar, fraction = fraction, percent = math.floor(fraction * 100),
        text = text, barText = showBar and Format.bar(fraction) or nil,
        remaining = (showBar and not done) and (Format.value(g - v, def.format, compact) .. " to go") or nil,
    }
end

-- Menu: grouped by category. filter: "all" | "inprogress" | "completed" | "blocked"
function VM.menu(filter)
    filter = filter or "all"
    local cats, order = {}, {}
    local done, total = 0, 0
    for _, def in ipairs(Registry.list()) do
        local r = VM.row(def)
        total = total + 1
        if r.completed then done = done + 1 end
        local show = filter == "all" or (filter == "completed" and r.completed)
            or (filter == "inprogress" and (r.status == "active" or r.status == "locked"))
            or (filter == "blocked" and r.status == "blocked")
        if show then
            if not cats[r.category] then cats[r.category] = {}; order[#order + 1] = r.category end
            table.insert(cats[r.category], r)
        end
    end
    local out = {}
    for _, c in ipairs(order) do out[#out + 1] = { category = c, rows = cats[c] } end
    return { categories = out, completed = done, total = total, trackedCount = #Tracker.list(), trackedMax = Tracker.MAX }
end

-- HUD (tab menu) panel: only tracked achievements, in tracking order, compact numbers.
function VM.hud()
    local rows = {}
    for _, id in ipairs(Tracker.list()) do
        local def = Registry.get(id)
        if def then rows[#rows + 1] = VM.row(def, true) end
    end
    return rows
end

return VM
