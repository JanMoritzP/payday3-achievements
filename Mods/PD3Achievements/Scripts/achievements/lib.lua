-- Helpers for generating achievement families.
local Lib = {}

local function fmt(n)
    local s = tostring(math.floor(n))
    return (s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end
Lib.fmt = fmt

-- Cumulative tier ladder: every tier counts from the very first event (progressWhileLocked) and
-- each tier requires the previous one, so tiers unlock in order but nothing is lost.
-- spec: prefix, category, event, thresholds{}, names{} (optional), describe(goal)->string,
--       filter, amount, mode
function Lib.ladder(R, spec)
    local prev
    for i, goal in ipairs(spec.thresholds) do
        local id = spec.prefix .. "_" .. i
        R.define{
            id = id, category = spec.category, event = spec.event, goal = goal,
            name = (spec.names and spec.names[i]) or (spec.title .. " " .. ({"I","II","III","IV","V","VI","VII","VIII"})[i]),
            description = spec.describe(goal),
            filter = spec.filter, amount = spec.amount, mode = spec.mode, format = spec.format, unit = spec.unit,
            requires = prev and { prev } or nil, progressWhileLocked = true,
        }
        prev = id
    end
end

return Lib
