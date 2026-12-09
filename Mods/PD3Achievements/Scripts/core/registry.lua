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
local Registry = { _defs = {}, _order = {} }

function Registry.define(def)
    assert(type(def.id) == "string", "achievement needs an id")
    assert(type(def.goal) == "number" and def.goal > 0, def.id .. ": goal must be > 0")
    assert(type(def.event) == "string", def.id .. ": event required")
    assert(not Registry._defs[def.id], "duplicate achievement id: " .. def.id)
    def.mode = def.mode or "add"
    def.category = def.category or "General"
    Registry._defs[def.id] = def
    Registry._order[#Registry._order + 1] = def.id
    return def
end

function Registry.get(id) return Registry._defs[id] end

function Registry.list()
    local out = {}
    for _, id in ipairs(Registry._order) do out[#out + 1] = Registry._defs[id] end
    return out
end

function Registry.reset() Registry._defs, Registry._order = {}, {} end

return Registry
