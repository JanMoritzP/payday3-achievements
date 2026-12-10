-- Live data collection for the DEBUG page (and for me: the file `collected.lua` next to the mod is what to send).
-- Everything is remembered across sessions:
--   args[path]          the first calls of every hooked game function, arguments described (class/name/value)
--   fields[event][key]  which payload fields an event delivered, with a sample value
--   values[kind][key]   lookup data the achievements depend on: map folders, difficulty index, bag types,
--                       weapon classes, interaction classes, ...
--   catalog[path]       every function seen by the catalogue recorder (F10), with call count + a sample
local Storage = require("core.storage")

local Collect = { path = nil, dirty = false, data = nil, MAX_SAMPLES = 3, MAX_CATALOG = 4000 }

local function fresh() return { args = {}, fields = {}, values = {}, catalog = {} } end
Collect.data = fresh()

function Collect.init(path)
    Collect.path = path
    local saved = path and Storage.load(path)
    Collect.data = fresh()
    if saved then for k in pairs(Collect.data) do if type(saved[k]) == "table" then Collect.data[k] = saved[k] end end end
end

-- Short readable description of any hook argument (never throws).
function Collect.describe(v)
    local t = type(v)
    if t == "nil" then return "nil" end
    if t == "number" or t == "boolean" then return tostring(v) end
    if t == "string" then return string.format("%q", v:sub(1, 80)) end
    local ok, name = pcall(function() return v:GetFullName() end)
    if ok and type(name) == "string" then
        local cls, rest = name:match("^(%S+)%s+(.+)$")
        return cls and (cls .. " " .. (rest:match("([^%.:]+)$") or rest)) or name
    end
    local ok2, s = pcall(function() return v:ToString() end)
    if ok2 and type(s) == "string" then return "str " .. string.format("%q", s:sub(1, 80)) end
    return t
end

-- Hooked function fired: keep the arguments of its first calls.
function Collect.args(path, self, ...)
    local e = Collect.data.args[path]
    if not e then e = { n = 0, samples = {} }; Collect.data.args[path] = e end
    e.n = e.n + 1
    if #e.samples < Collect.MAX_SAMPLES then
        local parts = { "self=" .. Collect.describe(self) }
        local n = select("#", ...)
        local args = { ... }
        for i = 1, math.min(n, 8) do parts[#parts + 1] = "a" .. i .. "=" .. Collect.describe(args[i]) end
        e.samples[#e.samples + 1] = table.concat(parts, "  ")
        Collect.dirty = true
    end
end

-- Mod event emitted from a hook: which fields did it carry?
function Collect.fields(event, payload)
    if type(payload) ~= "table" then return end
    local ev = Collect.data.fields[event]
    if not ev then ev = {}; Collect.data.fields[event] = ev end
    for k, v in pairs(payload) do
        local f = ev[k]
        if not f then f = { n = 0 }; ev[k] = f; Collect.dirty = true end
        f.n = f.n + 1
        local s = type(v) == "table" and "table" or tostring(v)
        if f.sample ~= s and (f.samples or 0) < 5 then f.sample, f.samples, Collect.dirty = s, (f.samples or 0) + 1, true end
    end
end

-- Lookup value seen (kind = "map" | "difficulty" | "bag" | "weapon" | "interaction" | ...). info = small table.
function Collect.value(kind, key, info)
    key = tostring(key)
    local k = Collect.data.values[kind]
    if not k then k = {}; Collect.data.values[kind] = k end
    local e = k[key]
    if not e then
        e = { n = 0 }
        for a, b in pairs(info or {}) do e[a] = b end
        k[key] = e
        Collect.dirty = true
    end
    e.n = e.n + 1
    return e.n == 1
end
function Collect.values(kind) return Collect.data.values[kind] or {} end

-- Catalogue recorder results (see game/catalog.lua): merge counts + first sample.
function Collect.catalog(path, n, sample)
    local c = Collect.data.catalog
    local e = c[path]
    if not e then
        local count = 0
        for _ in pairs(c) do count = count + 1 end
        if count >= Collect.MAX_CATALOG then return end
        e = { n = 0 }; c[path] = e
    end
    e.n = e.n + (n or 1)
    if sample and not e.sample then e.sample = sample end
    Collect.dirty = true
end

function Collect.save()
    if not (Collect.dirty and Collect.path) then return end
    if Storage.save(Collect.path, Collect.data) then Collect.dirty = false end
end

function Collect.reset() Collect.data, Collect.dirty = fresh(), false end

return Collect
