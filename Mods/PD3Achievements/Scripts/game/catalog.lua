-- Automatic catalogue: records "everything that happens" in every session, no key presses needed.
-- Hooks the game's NETWORK EVENTS and notifications in /Script/Starbreeze (functions named Multicast_*, Client_*,
-- OnRep_*, BP_On*): by design "something happened" calls on the game thread. Every call goes into game/collect.lua
-- (signature, arguments, heist, mission timeline) and from there into the session file and the wiki.
--
-- Stability, in layers:
--   * hooks are installed in small batches from the LoopAsync thread (the way the mod's own hooks are installed)
--   * before a batch is installed it is written to data/state.lua; if the game dies during installation, the next
--     start finds the batch there: its functions become SUSPECTS and are tried again one by one, last; a single
--     function that kills the game during installation is BANNED for good
--   * three sessions in a row that died while installing switch auto-recording off
--   * very chatty functions (more than SPAM calls in a session) are ignored and skipped in later sessions
--   * every callback is pcall'd and does nothing while recording is paused (Ctrl+F10)
-- Also written once per game version / heist, for discovering things nobody hooks yet:
--   data/functions_<stamp>.txt   every /Script/Starbreeze function (when their number changes = game update)
--   data/classes_<heist>.txt     every blueprint class loaded in a heist (Mason, sprinklers, ... live here)
local Collect = require("game.collect")
local Storage = require("core.storage")

local Catalog = { heistOnly = true, running = false, MAX = 1500, BATCH = 40, SPAM = 3000, hooked = 0, installed = {}, queue = {},
                  state = nil, statePath = nil, done = false }

Catalog.PREFIXES = { "Multicast_", "Client_", "OnRep_", "BP_On" }
-- Never hook these (spam, cosmetics, menus, movement, audio, cheats).
Catalog.EXCLUDE = { "Anim", "Montage", "Tick", "Movement", "Move", "Camera", "Sound", "Audio", "Voice", "VO_", "Cosmetic",
                    "Effect", "FX", "Particle", "Niagara", "Cheat", "MainMenu", "Lobby", "Party", "Social", "Store",
                    "Purchase", "Blackmarket", "Inventory", "Loadout", "Customiz", "Preview", "Matchmaking", "Voip",
                    "Ping", "Spectat", "Replay", "Debug", "Async", "Thread" }

local MODULE = "/Script/Starbreeze."
local function log(m) print("[PD3Ach] catalogue: " .. m) end

local function wanted(path)
    if path:sub(1, #MODULE) ~= MODULE then return false end
    local fn = path:match(":(.+)$") or ""
    local ok = false
    for _, p in ipairs(Catalog.PREFIXES) do if fn:sub(1, #p) == p then ok = true; break end end
    if not ok then return false end
    for _, e in ipairs(Catalog.EXCLUDE) do if path:find(e, 1, true) then return false end end
    return true
end
Catalog.wanted = wanted

-- ------------------------------------------------------------------ state (crash bookkeeping)
local function saveState() if Catalog.statePath then Storage.save(Catalog.statePath, Catalog.state, true) end end
local function count(t) local n = 0; for _ in pairs(t or {}) do n = n + 1 end; return n end

-- Call once at startup: reads what the previous session left behind.
function Catalog.init(statePath)
    Catalog.statePath = statePath
    Catalog.installed, Catalog.queue, Catalog.hooked, Catalog.done, Catalog.running = {}, {}, 0, false, false
    Catalog._started = false
    local s = statePath and Storage.load(statePath) or {}
    s.banned, s.suspects, s.spam, s.classesDone = s.banned or {}, s.suspects or {}, s.spam or {}, s.classesDone or {}
    s.crashStreak = s.crashStreak or 0
    if s.installing and #s.installing > 0 then
        s.crashStreak = s.crashStreak + 1
        if #s.installing == 1 then
            s.banned[s.installing[1]] = true
            s.suspects[s.installing[1]] = nil
            log("the game stopped while hooking " .. s.installing[1] .. ": that function is never hooked again")
        else
            for _, p in ipairs(s.installing) do s.suspects[p] = true end
            log("the game stopped while hooking " .. #s.installing .. " functions: they are tried one by one, last")
        end
        s.installing = nil
    end
    if s.crashStreak >= 3 and s.auto ~= false then
        s.auto = false
        log("3 sessions in a row ended while hooking: automatic recording is OFF (Ctrl+F10 starts it by hand)")
    end
    Catalog.state = s
    saveState()
    return s
end
function Catalog.autoEnabled() return Catalog.state and Catalog.state.auto ~= false end

-- ------------------------------------------------------------------ plan (game thread)
-- One pass over all objects: the list to hook, and the full function list when the game changed.
function Catalog.plan(ue, functionsPath)
    local s = Catalog.state or Catalog.init(nil)
    local all, list, seen = {}, {}, {}
    ue.forEachObject(function(full)
        if full:sub(1, 9) ~= "Function " then return end
        local path = full:match("^Function%s+(%S+)")
        if not path or seen[path] then return end
        seen[path] = true
        if path:sub(1, #MODULE) == MODULE then all[#all + 1] = path end
        if wanted(path) and not s.banned[path] and not s.spam[path] then list[#list + 1] = path end
    end)
    table.sort(all); table.sort(list)
    if functionsPath and #all > 0 and #all ~= s.functionsCount then
        Storage.writeFile(functionsPath, "-- every /Script/Starbreeze function (" .. #all .. ")\n" .. table.concat(all, "\n") .. "\n")
        s.functionsCount = #all
        log("game function list written (" .. #all .. " functions)")
    end
    -- normal functions in batches, suspects one by one at the end
    local normal, suspects = {}, {}
    for _, p in ipairs(list) do if s.suspects[p] then suspects[#suspects + 1] = p else normal[#normal + 1] = p end end
    while #normal + #suspects > Catalog.MAX and #normal > 0 do table.remove(normal) end
    Catalog.queue = {}
    for i = 1, #normal, Catalog.BATCH do
        local b = {}
        for j = i, math.min(#normal, i + Catalog.BATCH - 1) do b[#b + 1] = normal[j] end
        Catalog.queue[#Catalog.queue + 1] = b
    end
    for _, p in ipairs(suspects) do Catalog.queue[#Catalog.queue + 1] = { p } end
    saveState()
    log(string.format("%d functions to record (%d suspects, %d banned, %d too chatty)", #normal + #suspects, #suspects,
        count(s.banned), count(s.spam)))
    return #normal + #suspects
end

-- ------------------------------------------------------------------ install (LoopAsync thread)
local function callback(ue, path)
    return function(self, ...)
        if not Catalog.running then return end
        if Catalog.heistOnly and not Collect.inHeist() then return end   -- records heists only (menus: nothing)
        if Collect.sessionCount(path) > Catalog.SPAM then return end   -- too chatty: ignored
        local n = select("#", ...)
        local raw = { ... }
        local args = { ue.unwrap(self) }
        for i = 1, n do args[i + 1] = ue.unwrap(raw[i]) end
        pcall(Collect.call, path, "catalog", args, n + 1)
    end
end

-- One batch per call. Returns true when everything is installed.
function Catalog.step(ue)
    local s = Catalog.state
    if not s then return true end
    -- chatty functions: their callback already returns at once; remember them so later sessions skip them.
    -- (Not unhooked live: unregistering while the game thread may be inside the hook is not worth the risk.)
    Catalog._ticks = (Catalog._ticks or 0) + 1
    if not Catalog.done or Catalog._ticks % 30 == 0 then
        local changed = false
        for path in pairs(Catalog.installed) do
            if not s.spam[path] and Collect.sessionCount(path) > Catalog.SPAM then
                s.spam[path] = true; changed = true
                log("ignoring " .. path .. " (more than " .. Catalog.SPAM .. " calls; skipped in later sessions)")
            end
        end
        if changed then saveState() end
    end
    local batch = table.remove(Catalog.queue, 1)
    if not batch then
        if not Catalog.done then
            Catalog.done = true
            s.crashStreak = 0
            saveState()
            log("recording " .. Catalog.hooked .. " functions")
        end
        return true
    end
    s.installing = batch
    saveState()                               -- written BEFORE hooking: a crash here is attributed next start
    for _, path in ipairs(batch) do
        local ok, pre, post = pcall(ue.registerHook, path, callback(ue, path))
        if ok then
            Catalog.installed[path] = { pre = pre, post = post }
            Catalog.hooked = Catalog.hooked + 1
        end
        s.suspects[path] = nil
    end
    s.installing = nil
    saveState()
    return false
end

-- Start automatically (main.lua): plan on the game thread, then install from LoopAsync (1 batch per second).
function Catalog.start(ue, gameThreadLater, loopAsync, functionsPath, force)
    Catalog._args = { ue, gameThreadLater, loopAsync, functionsPath }
    if not force and not Catalog.autoEnabled() then log("automatic recording is off (Ctrl+F10 starts it by hand)"); return false end
    if Catalog._started then return true end
    Catalog._started = true
    Catalog.running = true
    gameThreadLater(function()
        local ok, err = pcall(Catalog.plan, ue, functionsPath)
        if not ok then log("planning failed: " .. tostring(err)); return end
        loopAsync(1000, function()
            local ok2, fin = pcall(Catalog.step, ue)
            if not ok2 then log("install step failed: " .. tostring(fin)); return true end
            return fin and next(Catalog.installed) == nil   -- keeps checking for chatty functions (every 30 s) while hooked
        end)
    end)
    return true
end

-- Ctrl+F10: pause / resume recording (the hooks stay; a paused callback returns at once).
function Catalog.toggle()
    if not Catalog._started and Catalog._args then   -- automatic recording was off: Ctrl+F10 starts it by hand
        local a = Catalog._args
        return Catalog.start(a[1], a[2], a[3], a[4], true)
    end
    Catalog.running = not Catalog.running
    log(Catalog.running and "recording resumed" or "recording paused (Ctrl+F10 resumes)")
    return Catalog.running
end

-- ------------------------------------------------------------------ class list per heist (game thread)
function Catalog.scanClasses(ue, heist, path)
    local s = Catalog.state
    if not s or s.classesDone[heist] then return false end
    local list, seen = {}, {}
    ue.forEachObject(function(full)
        local kind, name = full:match("^(%S*Class)%s+(%S+)")
        if kind and name and not seen[name] and name:sub(1, 6) == "/Game/" then seen[name] = true; list[#list + 1] = name end
    end)
    table.sort(list)
    Storage.writeFile(path, "-- blueprint classes loaded in " .. heist .. " (" .. #list .. ")\n" .. table.concat(list, "\n") .. "\n")
    s.classesDone[heist] = #list
    saveState()
    log("class list of " .. heist .. " written (" .. #list .. " classes)")
    return true
end

-- For the DEBUG page: every function the catalogue recorded, rarest first.
function Catalog.entries()
    local out = {}
    for path, f in pairs(Collect.data.functions or {}) do
        if f.src and f.src.catalog then out[#out + 1] = { path = path, n = f.n, sample = Collect.sampleText(f.samples[1]), f = f } end
    end
    table.sort(out, function(a, b) if a.n ~= b.n then return a.n < b.n end return a.path < b.path end)
    return out
end

return Catalog
