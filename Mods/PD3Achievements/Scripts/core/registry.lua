-- Achievement definitions. Definitions are static data; progress lives elsewhere.
--
-- Definition fields:
--   id          unique string
--   name, description, category
--   goal        number needed to complete
--   event       game event name that feeds this achievement (see game/hooks.lua)
--   filter      optional function(payload) -> bool
--   amount      optional function(payload) -> number to add (default payload.amount or 1)
--   mode        "add" (default) | "max" (progress = highest value seen, e.g. "kill 5 in a row")
--   hidden      optional bool, hide description until completed
--   requires    optional list of ids that must be COMPLETED before this one can complete
--               (chains/tiers). Until then it is "locked".
--   progressWhileLocked  optional bool. false (default): a locked achievement collects nothing
--               ("kill 500 MORE after tier 1"). true: it keeps collecting (capped at goal) and
--               completes the moment its prerequisites are done (cumulative tiers).
--   excludes    optional list of ids that are mutually exclusive with this one. Whichever of the
--               group completes first permanently "blocks" the others. Symmetric: you only need
--               to declare it on one side.
local Registry = { _defs = {}, _order = {} }

function Registry.define(def)
    assert(type(def.id) == "string", "achievement needs an id")
    assert(type(def.goal) == "number" and def.goal > 0, def.id .. ": goal must be > 0")
    assert(type(def.event) == "string", def.id .. ": event required")
    assert(not Registry._defs[def.id], "duplicate achievement id: " .. def.id)
    def.mode = def.mode or "add"
    def.category = def.category or "General"
    def.requires, def.excludes = def.requires or {}, def.excludes or {}
    Registry._defs[def.id] = def
    Registry._order[#Registry._order + 1] = def.id
    return def
end

-- Build reverse index (symmetric excludes) and check references/cycles.
-- Call after all definitions are loaded. Returns true or false, errorMessage.
function Registry.finalize()
    Registry._excluded = {}  -- id -> { ids that exclude it or that it excludes }
    for _, id in ipairs(Registry._order) do Registry._excluded[id] = {} end
    for _, id in ipairs(Registry._order) do
        local d = Registry._defs[id]
        for _, r in ipairs(d.requires) do
            if not Registry._defs[r] then return false, id .. " requires unknown id " .. r end
            if r == id then return false, id .. " requires itself" end
        end
        for _, x in ipairs(d.excludes) do
            if not Registry._defs[x] then return false, id .. " excludes unknown id " .. x end
            if x == id then return false, id .. " excludes itself" end
            table.insert(Registry._excluded[id], x)
            table.insert(Registry._excluded[x], id)
        end
    end
    local state = {}  -- 1 = visiting, 2 = done
    local function visit(id)
        if state[id] == 2 then return true end
        if state[id] == 1 then return false, "requires cycle through " .. id end
        state[id] = 1
        for _, r in ipairs(Registry._defs[id].requires) do
            local ok, err = visit(r)
            if not ok then return false, err end
        end
        state[id] = 2
        return true
    end
    for _, id in ipairs(Registry._order) do
        local ok, err = visit(id)
        if not ok then return false, err end
    end
    -- an achievement can't require something it is exclusive with
    for _, id in ipairs(Registry._order) do
        for _, r in ipairs(Registry._defs[id].requires) do
            for _, x in ipairs(Registry._excluded[id]) do
                if x == r then return false, id .. " both requires and excludes " .. r end
            end
        end
    end
    return true
end

function Registry.excludedWith(id) return (Registry._excluded or {})[id] or {} end

function Registry.get(id) return Registry._defs[id] end

function Registry.list()
    local out = {}
    for _, id in ipairs(Registry._order) do out[#out + 1] = Registry._defs[id] end
    return out
end

function Registry.reset() Registry._defs, Registry._order, Registry._excluded = {}, {}, nil end

return Registry
