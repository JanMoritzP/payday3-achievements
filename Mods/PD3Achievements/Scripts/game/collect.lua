-- Live game knowledge, collected automatically while you play (game/files.lua has the file names). Two stores with
-- the same format (sorted + indented files):
--   Collect.data     everything so far (data/collected.lua): the DEBUG tab
--   Collect.session  only this game session (data/session_<start time>.lua): never overwritten by a later session.
--                    Session files add up without double counting, so ALL of them can go into wiki/data/.
--   Collect.heist    only the heist being played (data/heist_<heist>_<start time>.lua): opened when a heist starts,
--                    closed when you leave it (level load, other heist). meta has the result and duration.
--                    The same data is also in the session file: the wiki reads session files, not both.
-- Both are the raw material of the wiki (tools/build_wiki.py). Nothing has to be collected twice.
--
--   meta                      format version, first/last session date, session count
--   functions[path]           every game function that fired, from any source (mod hooks, automatic catalogue, F3 trace):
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

local HEADER = "-- PD3Achievements collected game data (format: game/collect.lua).\n"

-- path: the merged file (data/collected.lua); sessionPath: this session's file (data/session_<stamp>.lua).
function Collect.init(path, sessionPath)
    Collect.path, Collect.sessionPath = path, sessionPath
    local saved = path and Storage.load(path)
    if saved and not (saved.meta and saved.meta.version) then saved = migrate(saved) end
    Collect.data = fresh()
    if saved then for k in pairs(Collect.data) do if type(saved[k]) == "table" then Collect.data[k] = saved[k] end end end
    local m = Collect.data.meta
    m.version, m.sessions, m.kind = Collect.VERSION, (m.sessions or 0) + 1, "cumulative"
    m.first = m.first or Collect.today(); m.last = Collect.today()
    Collect.session = fresh()
    Collect.session.meta.kind, Collect.session.meta.sessions = "session", 1
    Collect.session.meta.first, Collect.session.meta.last = Collect.today(), Collect.today()
    Collect.session.meta.started = os.date("%Y-%m-%d %H:%M:%S")
    Collect._ctx = { checked = -1e9 }
    Collect.dirty, Collect.sessionDirty = true, true
end

-- This session's file (and the running heist's file): small, saved often.
function Collect.saveSession()
    if Collect.saveHeist then Collect.saveHeist() end
    if not (Collect.sessionDirty and Collect.sessionPath) then return end
    Collect.session.meta.saved = os.date("%Y-%m-%d %H:%M:%S")
    if Storage.save(Collect.sessionPath, Collect.session, true, HEADER .. "-- One game session. Send every session_*.lua file.\n") then
        Collect.sessionDirty = false
    end
end
-- The merged file: bigger, saved at quiet moments (mission end, level load, every few minutes).
function Collect.save()
    if not (Collect.dirty and Collect.path) then return end
    if Storage.save(Collect.path, Collect.data, true, HEADER .. "-- Everything so far, merged (the DEBUG tab reads this).\n") then
        Collect.dirty = false
    end
end
function Collect.saveAll() Collect.saveSession(); Collect.save() end

-- ---------------------------------------------------------------- one file per heist
-- main.lua sets Collect.heistPath(heistId) -> file path (nil = no heist files, e.g. tests that do not want them).
Collect.heistPath = nil
function Collect.saveHeist()
    local h = Collect.heist
    if not (h and Collect.heistDirty and Collect.heistFile) then return end
    h.meta.saved = os.date("%Y-%m-%d %H:%M:%S")
    if Storage.save(Collect.heistFile, h, true, HEADER .. "-- One heist (" .. tostring(h.meta.heist) .. ", " .. tostring(h.meta.started) .. ").\n") then
        Collect.heistDirty = false
    end
end
local function openHeist(heist, map)
    local h = fresh()
    h.meta.kind, h.meta.heist, h.meta.map, h.meta.result = "heist", heist, map, "running"
    h.meta.first, h.meta.last, h.meta.started = Collect.today(), Collect.today(), os.date("%Y-%m-%d %H:%M:%S")
    Collect.heist, Collect.heistDirty = h, true
    local ok, p = pcall(function() return Collect.heistPath and Collect.heistPath(heist) end)
    Collect.heistFile = ok and p or nil
end
-- The heist is over (left it, level load, other heist): write its file one last time and close it.
-- result: "completed" (heist.completed was seen) or "left".
function Collect.endHeist(why)
    local h = Collect.heist
    if not h then return end
    local c = Collect._ctx or {}
    h.meta.result = h.meta.result == "completed" and "completed" or "left"
    h.meta.ended, h.meta.endedBy = os.date("%Y-%m-%d %H:%M:%S"), why
    if c.t0 then h.meta.duration = math.floor(Collect.now() - c.t0) end
    Collect.heistDirty = true
    Collect.saveHeist()
    Collect.lastHeistFile = Collect.heistFile
    Collect.heist, Collect.heistFile = nil, nil
    if c.heist then c.heist, c.mission, c.checked = nil, nil, -1e9 end   -- the next call asks the game again
    if Collect.onHeistEnded then pcall(Collect.onHeistEnded, h.meta) end
end
-- heist.completed: mark the result (the file is closed when you leave the heist).
function Collect.heistCompleted(payload)
    local h = Collect.heist
    if not h then return end
    h.meta.result = "completed"
    if type(payload) == "table" then
        local r = {}
        for k, v in pairs(payload) do if type(v) ~= "table" then r[tostring(k)] = Collect.redact(tostring(v)) end end
        h.meta.completed = r
    end
    Collect.heistDirty = true
    Collect.saveHeist()
end
-- Inside a heist right now? (cheap; asks the game at most every CONTEXT_EVERY seconds)
function Collect.inHeist() return Collect.where() ~= "menu" end

function Collect.reset()
    Collect.data, Collect.session, Collect.dirty, Collect.sessionDirty, Collect._ctx = fresh(), fresh(), false, false, { checked = -1e9 }
    Collect.heist, Collect.heistFile, Collect.heistDirty = nil, nil, false
end
local function stores()
    local s = { Collect.data }
    if Collect.session then s[#s + 1] = Collect.session end
    if Collect.heist then s[#s + 1] = Collect.heist end
    return s
end
local function touched() Collect.dirty, Collect.sessionDirty = true, true; if Collect.heist then Collect.heistDirty = true end end

-- ---------------------------------------------------------------- context + mission timeline
-- Known heists always count; an unknown map ("map:<folder>", e.g. a new DLC heist) counts unless it looks like a menu
-- or loading level (main menu, lobby, ... are not heists: no heist file, catalogue silent).
Collect.NOT_HEIST = { "menu", "lobby", "frontend", "entry", "startup", "transition", "loading", "intro", "splash", "safehouse", "hub" }
function Collect.isHeist(id)
    if type(id) ~= "string" or id == "" then return false end
    if id:sub(1, 4) ~= "map:" then return true end
    local l = id:lower()
    for _, w in ipairs(Collect.NOT_HEIST) do if l:find(w, 5, true) then return false end end
    return true
end
-- Which heist are we in? Asked at most every CONTEXT_EVERY seconds, from hook callbacks (= game thread).
function Collect.where()
    local c = Collect._ctx or { checked = -1e9 }
    Collect._ctx = c
    local now = Collect.now()
    if now - c.checked >= Collect.CONTEXT_EVERY then
        c.checked = now
        local ok, heist, map = pcall(Collect.context)
        if not ok or not Collect.isHeist(heist) then heist, map = nil, nil end
        if heist ~= c.heist then
            if c.heist and Collect.heist then Collect.endHeist(heist and "another heist" or "left the heist") end
            c.heist, c.map = heist, map
            if heist then   -- a new mission starts: new timeline, new heist file
                c.t0, c.seen = now, {}
                openHeist(heist, map)
                local mission = { heist = heist, map = map, date = Collect.today(), time = os.date("%H:%M:%S"), timeline = {} }
                for _, d in ipairs(stores()) do
                    local ms = d.missions
                    ms[#ms + 1] = mission   -- the same table in both stores
                    while #ms > Collect.MAX_MISSIONS do table.remove(ms, 1) end
                end
                c.mission = mission
                if Collect.onNewMission then pcall(Collect.onNewMission, heist, map) end
            else c.mission = nil end
            touched()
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

local function callInto(d, path, src, args, n, heist, t, params)
    local fns = d.functions
    local f = fns[path]
    if not f then
        if count(fns) >= Collect.MAX_FUNCTIONS then return end
        f = { n = 0, first = Collect.today(), src = {}, heists = {}, samples = {} }
        fns[path] = f
    end
    f.src[src] = true
    if f.params == nil then f.params = params end
    f.n = f.n + 1
    f.last = Collect.today()
    f.heists[heist] = (f.heists[heist] or 0) + 1
    -- a few samples per heist, so the wiki shows what the arguments look like in different places
    if #f.samples < Collect.MAX_SAMPLES then
        local same = 0
        for _, smp in ipairs(f.samples) do if smp.heist == heist then same = same + 1 end end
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
end

-- Signatures are read once per function and session (reflection), then shared by both stores.
Collect._sig = {}
-- A game function fired. src: "hook" | "catalog" | "trace". args = { self, a1, ... } (already unwrapped), n = #args.
function Collect.call(path, src, args, n)
    local params = Collect._sig[path]
    if params == nil then
        local known = Collect.data.functions[path]
        if known and known.params then params = known.params
        else
            local ok, p = pcall(Collect.signature, path)
            params = (ok and type(p) == "table") and p or false
        end
        Collect._sig[path] = params
    end
    local heist, t = Collect.where()
    timeline(path, t)
    for _, d in ipairs(stores()) do callInto(d, path, src, args, n, heist, t, params) end
    touched()
end
-- How often a function fired in this session (the catalogue drops very chatty ones).
function Collect.sessionCount(path)
    local f = (Collect.session or Collect.data).functions[path]
    return f and f.n or 0
end

local function eventInto(d, name, payload, heist)
    local e = d.events[name]
    if not e then e = { n = 0, heists = {}, fields = {} }; d.events[name] = e end
    e.n = e.n + 1
    e.heists[heist] = (e.heists[heist] or 0) + 1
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
end
-- A mod event was emitted from a hook: which fields, which types, which values?
function Collect.event(name, payload)
    if type(payload) ~= "table" then return end
    local heist, t = Collect.where()
    timeline("event " .. name, t)
    for _, d in ipairs(stores()) do eventInto(d, name, payload, heist) end
    touched()
end

-- Lookup value seen (kind = "map" | "difficulty" | "bag" | "weapon" | "interaction" | "door" | "character").
-- Returns true the first time ever (merged store).
function Collect.value(kind, key, info)
    key = tostring(key)
    local first = false
    for i, d in ipairs(stores()) do
        local k = d.values[kind]
        if not k then k = {}; d.values[kind] = k end
        local e = k[key]
        if not e then
            e = { n = 0, first = Collect.today() }
            for a, b in pairs(info or {}) do e[a] = b end
            k[key] = e
            if i == 1 then first = true end
        end
        e.n = e.n + 1
    end
    touched()
    return first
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
