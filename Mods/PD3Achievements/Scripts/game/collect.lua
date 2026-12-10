-- Live game knowledge, collected while you play and saved as `collected.lua` next to the mod (sorted + indented, so
-- snapshots diff cleanly). This file is the raw material of the wiki (wiki/, built by tools/build_wiki.py) and of the
-- DEBUG tab. Everything is merged across sessions; nothing has to be collected twice.
--
--   meta                      format version, first/last session date, session count
--   functions[path]           every game function that fired, from any source (mod hooks, F10 catalogue, F3 trace):
--       n, first, last          call count, first/last date seen ("YYYY-MM-DD")
--       src                     { hook = true, catalog = true, trace = true }: who recorded it
--       params                  signature from reflection: { {name, type, ret?, out?}, ... } (false = not readable)
--       heists[heist]           calls per heist ("menu" outside a heist)
--       samples                 { {heist, t, args = {paramName = description}} } a few per heist
--   events[name]              every mod event emitted from a hook: n, heists, fields[key] = {n, types, values}
--   values[kind][key]         lookups the achievements depend on: map, difficulty, bag, weapon, interaction, door
--   missions                  the last MAX_MISSIONS heists played: { heist, map, date, timeline = { {t, what}, ... } }
--                             timeline = FIRST occurrence of each function / event in that mission, in order
--                             (t = seconds since the mission was detected). The story-mission raw material.
local Storage = require("core.storage")

local Collect = { VERSION = 2, path = nil, dirty = false, data = nil,
                  SAMPLES_PER_HEIST = 2, MAX_SAMPLES = 8, MAX_VALUES = 6, MAX_FUNCTIONS = 6000,
                  MAX_MISSIONS = 12, MAX_TIMELINE = 500, CONTEXT_EVERY = 5 }

-- Engine side (set by main.lua; tests replace them).
Collect.now       = function() return os.time() end
Collect.today     = function() return os.date("%Y-%m-%d") end
Collect.signature = function(path) return nil end      -- path -> params list or nil
Collect.context   = function() return nil, nil end     -- -> heist id, map folder (nil = not in a heist)

local function fresh()
    return { meta = { version = Collect.VERSION, sessions = 0 }, functions = {}, events = {}, values = {}, missions = {} }
end
Collect.data = fresh()

-- ---------------------------------------------------------------- privacy
-- Account ids (32 hex chars), platform ids (15+ digits) and e-mail addresses never reach the file.
function Collect.redact(s)
    s = s:gsub(string.rep("%x", 32), "<id>")
    s = s:gsub(string.rep("%d", 15) .. "%d*", "<id>")
    s = s:gsub("[%w%.%-_]+@[%w%.%-]+%.%a+", "<email>")
    return s
end

-- Short readable description of any hook argument (never throws).
function Collect.describe(v)
    local t = type(v)
    if t == "nil" then return "nil" end
    if t == "number" then
        if v == math.floor(v) and v < 1e15 and v > -1e15 then return string.format("%d", v) end
        return string.format("%.3f", v)
    end
    if t == "boolean" then return tostring(v) end
    if t == "string" then return Collect.redact(string.format("%q", v:sub(1, 80))) end
    local ok, name = pcall(function() return v:GetFullName() end)
    if ok and type(name) == "string" then
        local cls, rest = name:match("^(%S+)%s+(.+)$")
        return Collect.redact(cls and (cls .. " " .. (rest:match("([^%.:]+)$") or rest)) or name)
    end
    local ok2, s = pcall(function() return v:ToString() end)
    if ok2 and type(s) == "string" then return Collect.redact("str " .. string.format("%q", s:sub(1, 80))) end
    return t
end

-- ---------------------------------------------------------------- load / migrate / save
-- Format 1 (before the wiki): args / fields / catalog tables. Converted, nothing is lost.
local function migrate(old)
    local d = fresh()
    for k, v in pairs(old.values or {}) do d.values[k] = v end
    for path, a in pairs(old.args or {}) do
        local f = { n = a.n or 0, src = { hook = true }, heists = {}, samples = {} }
        for _, s in ipairs(a.samples or {}) do f.samples[#f.samples + 1] = { heist = "?", raw = s } end
        d.functions[path] = f
    end
    for path, c in pairs(old.catalog or {}) do
        local f = d.functions[path] or { n = 0, src = {}, heists = {}, samples = {} }
        f.n = math.max(f.n, c.n or 0); f.src.catalog = true
        if c.sample and #f.samples == 0 then f.samples[1] = { heist = "?", raw = c.sample } end
        d.functions[path] = f
    end
    for ev, fields in pairs(old.fields or {}) do
        local e = { n = 0, heists = {}, fields = {} }
        for k, x in pairs(fields) do
            e.fields[k] = { n = x.n or 0, types = {}, values = x.sample and { x.sample } or {} }
            e.n = math.max(e.n, x.n or 0)
        end
        d.events[ev] = e
    end
    return d
end
Collect.migrate = migrate

function Collect.init(path)
    Collect.path = path
    local saved = path and Storage.load(path)
    if saved and not (saved.meta and saved.meta.version) then saved = migrate(saved) end
    Collect.data = fresh()
    if saved then for k in pairs(Collect.data) do if type(saved[k]) == "table" then Collect.data[k] = saved[k] end end end
    local m = Collect.data.meta
    m.version, m.sessions = Collect.VERSION, (m.sessions or 0) + 1
    m.first = m.first or Collect.today(); m.last = Collect.today()
    Collect._ctx = { checked = -1e9 }
    Collect.dirty = true
end

function Collect.save()
    if not (Collect.dirty and Collect.path) then return end
    local f = io.open(Collect.path, "w")
    if not f then return end
    f:write("-- PD3Achievements: collected game data (format: game/collect.lua). Send this file.\n")
    f:write(Storage.encode(Collect.data, true)); f:write("\n"); f:close()
    Collect.dirty = false
end

function Collect.reset() Collect.data, Collect.dirty, Collect._ctx = fresh(), false, { checked = -1e9 } end

-- ---------------------------------------------------------------- context + mission timeline
-- Which heist are we in? Asked at most every CONTEXT_EVERY seconds, from hook callbacks (= game thread).
function Collect.where()
    local c = Collect._ctx or { checked = -1e9 }
    Collect._ctx = c
    local now = Collect.now()
    if now - c.checked >= Collect.CONTEXT_EVERY then
        c.checked = now
        local ok, heist, map = pcall(Collect.context)
        if not ok then heist, map = nil, nil end
        if heist ~= c.heist then
            c.heist, c.map = heist, map
            if heist then   -- a new mission starts: new timeline
                c.t0, c.seen = now, {}
                local ms = Collect.data.missions
                ms[#ms + 1] = { heist = heist, map = map, date = Collect.today(), timeline = {} }
                while #ms > Collect.MAX_MISSIONS do table.remove(ms, 1) end
                c.mission = ms[#ms]
            else c.mission = nil end
            Collect.dirty = true
        end
    end
    return c.heist or "menu", c.heist and (now - (c.t0 or now)) or nil
end

local function timeline(what, t)
    local c = Collect._ctx
    if not (c and c.mission and t) or c.seen[what] then return end
    c.seen[what] = true
    local tl = c.mission.timeline
    if #tl < Collect.MAX_TIMELINE then tl[#tl + 1] = { t = t, what = what } end
end

-- ---------------------------------------------------------------- recording
local function count(t) local n = 0; for _ in pairs(t) do n = n + 1 end; return n end

-- A game function fired. src: "hook" | "catalog" | "trace". args = { self, a1, ... } (already unwrapped), n = #args.
function Collect.call(path, src, args, n)
    local fns = Collect.data.functions
    local f = fns[path]
    if not f then
        if count(fns) >= Collect.MAX_FUNCTIONS then return end
        f = { n = 0, first = Collect.today(), src = {}, heists = {}, samples = {} }
        fns[path] = f
    end
    f.src[src] = true
    if f.params == nil then
        local ok, p = pcall(Collect.signature, path)
        f.params = (ok and type(p) == "table") and p or false
    end
    f.n = f.n + 1
    f.last = Collect.today()
    local heist, t = Collect.where()
    f.heists[heist] = (f.heists[heist] or 0) + 1
    timeline(path, t)
    -- a few samples per heist, so the wiki shows what the arguments look like in different places
    if #f.samples < Collect.MAX_SAMPLES then
        local same = 0
        for _, s in ipairs(f.samples) do if s.heist == heist then same = same + 1 end end
        if same < Collect.SAMPLES_PER_HEIST then
            local names, hasRet = {}, false
            for _, p in ipairs(f.params or {}) do
                if p.ret then hasRet = true else names[#names + 1] = p.name end
            end
            local named = { self = Collect.describe(args[1]) }
            for i = 2, math.min(n or #args, 13) do
                local name = names[i - 1] or ((hasRet and i - 1 == #names + 1) and "return") or ("a" .. (i - 1))
                named[name] = Collect.describe(args[i])
            end
            f.samples[#f.samples + 1] = { heist = heist, t = t, args = named }
        end
    end
    Collect.dirty = true
end

-- A mod event was emitted from a hook: which fields, which types, which values?
function Collect.event(name, payload)
    if type(payload) ~= "table" then return end
    local e = Collect.data.events[name]
    if not e then e = { n = 0, heists = {}, fields = {} }; Collect.data.events[name] = e end
    e.n = e.n + 1
    local heist, t = Collect.where()
    e.heists[heist] = (e.heists[heist] or 0) + 1
    timeline("event " .. name, t)
    for key, v in pairs(payload) do
        local k = tostring(key)
        local f = e.fields[k]
        if not f then f = { n = 0, types = {}, values = {} }; e.fields[k] = f end
        f.n = f.n + 1
        f.types[type(v)] = true
        local s = type(v) == "table" and "table" or Collect.redact(tostring(v))
        local known = false
        for _, x in ipairs(f.values) do if x == s then known = true; break end end
        if not known and #f.values < Collect.MAX_VALUES then f.values[#f.values + 1] = s end
    end
    Collect.dirty = true
end

-- Lookup value seen (kind = "map" | "difficulty" | "bag" | "weapon" | "interaction" | "door"). info = small table.
function Collect.value(kind, key, info)
    key = tostring(key)
    local k = Collect.data.values[kind]
    if not k then k = {}; Collect.data.values[kind] = k end
    local e = k[key]
    if not e then
        e = { n = 0, first = Collect.today() }
        for a, b in pairs(info or {}) do e[a] = b end
        k[key] = e
        Collect.dirty = true
    end
    e.n = e.n + 1
    return e.n == 1
end
function Collect.values(kind) return Collect.data.values[kind] or {} end

-- ---------------------------------------------------------------- readers (DEBUG tab, wiki)
function Collect.fn(path) return Collect.data.functions[path] end
function Collect.signatureText(path, f)
    f = f or Collect.data.functions[path]
    local fn = path:match(":(.+)$") or path
    if not (f and f.params) then return fn .. "(?)" end
    local parts, ret = {}, nil
    for _, p in ipairs(f.params) do
        if p.ret then ret = p.type else parts[#parts + 1] = (p.out and "out " or "") .. p.type .. " " .. p.name end
    end
    return (ret and (ret .. " ") or "") .. fn .. "(" .. table.concat(parts, ", ") .. ")"
end
function Collect.sampleText(s)
    if not s then return "" end
    if s.raw then return s.raw end
    local keys = {}
    for k in pairs(s.args or {}) do if k ~= "self" then keys[#keys + 1] = k end end
    table.sort(keys)
    local parts = { "self=" .. tostring((s.args or {}).self) }
    for _, k in ipairs(keys) do parts[#parts + 1] = k .. "=" .. s.args[k] end
    return table.concat(parts, "  ")
end

return Collect
