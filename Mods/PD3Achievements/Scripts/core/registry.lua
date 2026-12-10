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
--   where       optional declarative filter (alternative to `filter`, no code needed):
--               { heist = "dirty_ice", stealth = true, difficulty = {"hard","overkill"} }
--               every key must equal the payload value (a list means "any of these").
--   amountFrom  optional payload field name to add instead of 1, e.g. "value"
--   format      how numbers are shown: "number" (default) | "money" | "duration" (value in seconds)
--   unit        optional label shown after the numbers, e.g. "kills"
--   hidden      optional bool, hide description until completed
--   distinct    optional payload field name: count each distinct value once ("heist" = every heist, any order)
--   requires    optional list of ids that must be COMPLETED before this one can complete
--               (chains/tiers). Until then it is "locked".
--   progressWhileLocked  optional bool. false (default): a locked achievement collects nothing
--               ("kill 500 MORE after tier 1"). true: it keeps collecting (capped at goal) and
--               completes the moment its prerequisites are done (cumulative tiers).
local Registry = { _defs = {}, _order = {}, texts = {} }

-- Text overrides (texts.lua, written by tools/text_editor.html): { [id] = { name = "...", description = "..." } }.
-- Applied when an achievement is defined, so they also work for extension achievements ("mymod/id").
function Registry.setTexts(t) Registry.texts = type(t) == "table" and t or {} end

-- namespace (optional): set for extension achievements; the stored id becomes "namespace/id".
function Registry.define(def, namespace)
    assert(type(def.id) == "string", "achievement needs an id")
    assert(not def.id:find("/", 1, true), def.id .. ": '/' is reserved for namespaces")
    if namespace then def.namespace, def.localId, def.id = namespace, def.id, namespace .. "/" .. def.id end
    local text = Registry.texts[def.id]
    if type(text) == "table" then
        if type(text.name) == "string" and text.name ~= "" then def.defaultName, def.name = def.name, text.name end
        if type(text.description) == "string" and text.description ~= "" then
            def.defaultDescription, def.description = def.description, text.description
        end
    end
    if def.where and not def.filter then
        local where = def.where
        def.filter = function(p)
            for k, want in pairs(where) do
                local have = p[k]
                if type(want) == "table" then
                    local hit = false
                    for _, w in ipairs(want) do if w == have then hit = true; break end end
                    if not hit then return false end
                elseif have ~= want then return false end
            end
            return true
        end
    end
    if def.amountFrom and not def.amount then
        local field = def.amountFrom
        def.amount = function(p) return tonumber(p[field]) or 0 end
    end
    assert(type(def.goal) == "number" and def.goal > 0, def.id .. ": goal must be > 0")
    assert(type(def.event) == "string", def.id .. ": event required")
    assert(not Registry._defs[def.id], "duplicate achievement id: " .. def.id)
    def.mode = def.mode or "add"
    def.format = def.format or "number"
    def.category = def.category or namespace or "General"
    def.requires = def.requires or {}
    def.excludes = nil   -- the old "mutually exclusive" mechanism was removed; the field is ignored
    Registry._defs[def.id] = def
    Registry._order[#Registry._order + 1] = def.id
    return def
end

-- Check references/cycles.
-- Call after all definitions are loaded. Returns true or false, errorMessage.
function Registry.finalize()
    -- resolve unqualified refs: an extension's own id wins, otherwise a core id
    for _, id in ipairs(Registry._order) do
        local d = Registry._defs[id]
        if d.namespace then
            for i, ref in ipairs(d.requires) do
                if not ref:find("/", 1, true) and Registry._defs[d.namespace .. "/" .. ref] then
                    d.requires[i] = d.namespace .. "/" .. ref
                end
            end
        end
    end
    for _, id in ipairs(Registry._order) do
        local d = Registry._defs[id]
        for _, r in ipairs(d.requires) do
            if not Registry._defs[r] then return false, id .. " requires unknown id " .. r end
            if r == id then return false, id .. " requires itself" end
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
    return true
end

-- Remove every achievement of one extension (used to roll back a broken extension).
function Registry.removeNamespace(ns)
    local keep, n = {}, 0
    for _, id in ipairs(Registry._order) do
        if Registry._defs[id].namespace == ns then Registry._defs[id] = nil; n = n + 1
        else keep[#keep + 1] = id end
    end
    Registry._order = keep
    return n
end


function Registry.get(id) return Registry._defs[id] end

function Registry.list()
    local out = {}
    for _, id in ipairs(Registry._order) do out[#out + 1] = Registry._defs[id] end
    return out
end

function Registry.reset() Registry._defs, Registry._order, Registry.texts = {}, {}, {} end

return Registry
