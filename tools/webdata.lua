-- Plain data for the web pages (tools/build_web.py -> tools/text_editor.html, wiki/index.html): the achievement
-- list, the event reference, hooked game functions, heists and weapons. Functions are left out (not data).
local Core     = require("core")
local Events   = require("game.events")
local HookDefs = require("game.hookdefs")
local Heists   = require("achievements.heists")
local Weapons  = require("achievements.weapons")

local X = {}

local function plain(v, seen)
    local t = type(v)
    if t == "function" or t == "userdata" or t == "thread" then return nil end
    if t ~= "table" then return v end
    seen = seen or {}
    if seen[v] then return nil end
    seen[v] = true
    local out = {}
    for k, x in pairs(v) do
        if type(k) ~= "function" then out[k] = plain(x, seen) end
    end
    seen[v] = nil
    return out
end

function X.achievements()
    local out = {}
    for _, d in ipairs(Core.Registry.list()) do
        out[#out + 1] = { id = d.id, name = d.name or d.id, description = d.description or "", category = d.category,
                          goal = d.goal, unit = d.unit or "", event = d.event, hidden = d.hidden and true or false,
                          requires = plain(d.requires or {}) }
    end
    return out
end

function X.reference()
    local events = {}
    for _, e in ipairs(Events.list) do
        local f = {}
        for _, x in ipairs(e.fields or {}) do f[#f + 1] = { name = x[1], type = x[2], desc = x[3], verified = x.verified ~= false } end
        events[#events + 1] = { name = e.name, group = e.group, status = e.status, summary = e.summary, when = e.when,
                                hint = e.hint, derived = e.derived, internal = e.internal and true or false,
                                mod = e.mod and true or false, fields = f }
    end
    local hooks = {}
    for _, def in ipairs(HookDefs.defs) do
        local list = hooks[def.event] or {}
        hooks[def.event] = list
        for _, c in ipairs(def.candidates or {}) do list[#list + 1] = c.path end
    end
    local heists = {}
    for _, h in ipairs(Heists.HEISTS) do
        local special = {}
        for _, s in ipairs(h.special or {}) do special[#special + 1] = { kind = s.kind, id = s.id, name = s.name, desc = s.desc } end
        heists[#heists + 1] = { id = h.id, name = h.name, maps = plain(h.maps or {}), special = special }
    end
    local weapons = {}
    for _, w in ipairs(Weapons.WEAPONS) do weapons[#weapons + 1] = { id = w.id, name = w.name, cat = w.cat } end
    local inter = {}
    for _, k in ipairs(HookDefs.INTERACTIONS or {}) do inter[#inter + 1] = { kind = k.kind, match = plain(k.match) } end
    return { events = events, hooks = hooks, heists = heists, weapons = weapons, interactions = inter }
end

return X
