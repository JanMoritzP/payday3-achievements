-- Extension system: lets OTHER mods add achievements (and feed them events).
--
-- An extension is a file named `pd3ach_extension.lua` in the root of the other mod's folder
-- (Mods/<TheirMod>/pd3ach_extension.lua), or any .lua file in Mods/PD3Achievements/extensions/.
-- It returns a spec table:
--   { modid = "mymod", name = "My Mod", api = 1,
--     achievements = { { id="x", name="...", description="...", goal=10, event="mymod.thing", where={...} }, ... },
--     setup = function(api) ... end }          -- optional code, runs inside THIS mod's Lua state
-- Both parts are optional. See EXTENSIONS.md.
local Registry = require("core.registry")
local Events   = require("core.events")
local Progress = require("core.progress")
local Tracker  = require("core.tracker")
local Mailbox  = require("core.mailbox")

local Extensions = { API_VERSION = 1, loaded = {}, failed = {}, _log = print }
-- Game side, set by main.lua (core stays engine-free): { events = fn() -> reference, hook = fn(def) }.
Extensions.game = nil

local RESERVED = { "achievement.", "tracker." }

local function log(msg) Extensions._log("[PD3Ach] ext: " .. msg) end

local function makeApi(modid)
    local api = { modid = modid, version = Extensions.API_VERSION }
    function api.define(def) return Registry.define(def, modid) end
    -- Events must be namespaced "<modid>." so an extension can't fake game or achievement events.
    function api.emit(name, payload)
        assert(type(name) == "string" and name:sub(1, #modid + 1) == modid .. ".",
            "extension '" .. modid .. "' may only emit events named '" .. modid .. ".*'")
        Events.emit(name, payload)
    end
    function api.on(name, fn) Events.on(name, fn) end       -- listening is unrestricted (read-only)
    function api.status(id) return Progress.status(Registry.get(modid .. "/" .. id) and (modid .. "/" .. id) or id) end
    function api.progress(id)
        local full = Registry.get(modid .. "/" .. id) and (modid .. "/" .. id) or id
        if Registry.get(full) then return Progress.get(full) end
    end
    function api.log(m) log(modid .. ": " .. tostring(m)) end
    -- The event reference (game/events.lua): { ["enemy.killed"] = { summary, when, status, fields = {...} }, ... }
    function api.events() return Extensions.game and Extensions.game.events() or {} end
    -- Hook a game function through the core's resolver (retries while heist classes load, records signature +
    -- arguments into collected.lua / the wiki). def = { event = "<modid>.x", candidates = { { path = "/Script/...",
    -- when = "post", extract = function(self, ...) return payload_or_nil end } } }. The event must be "<modid>.*".
    function api.hook(def)
        assert(type(def) == "table" and type(def.event) == "string" and def.event:sub(1, #modid + 1) == modid .. ".",
            "extension '" .. modid .. "' may only hook events named '" .. modid .. ".*'")
        assert(type(def.candidates) == "table", "hook needs candidates = { { path = ..., extract = ... } }")
        if not Extensions.game then return false end
        Extensions.game.hook(def)
        return true
    end
    return api
end

-- Load one spec. Returns ok, err. A bad extension is rolled back completely and never breaks the core.
function Extensions.register(spec)
    if type(spec) ~= "table" then return false, "extension file must return a table" end
    local modid = spec.modid
    if type(modid) ~= "string" or not modid:match("^[%w_%-]+$") then return false, "invalid or missing modid" end
    if Extensions.loaded[modid] then return false, "modid already loaded: " .. modid end
    if (spec.api or 1) > Extensions.API_VERSION then
        return false, "needs API v" .. spec.api .. ", this mod provides v" .. Extensions.API_VERSION
    end
    local api = makeApi(modid)
    local ok, err = pcall(function()
        for _, def in ipairs(spec.achievements or {}) do api.define(def) end
        if spec.setup then spec.setup(api) end
    end)
    if ok then
        local fok, ferr = Registry.finalize()
        if not fok then ok, err = false, ferr end
    end
    if not ok then
        Registry.removeNamespace(modid)
        Registry.finalize()
        Extensions.failed[modid] = tostring(err)
        log("REJECTED " .. modid .. ": " .. tostring(err))
        return false, tostring(err)
    end
    Extensions.loaded[modid] = { name = spec.name or modid, count = #(spec.achievements or {}) }
    Progress.start()      -- subscribe any new event names (idempotent)
    Tracker.restore()     -- re-track saved ids that belong to this extension
    Events.emit("extension.loaded", { modid = modid })
    log("loaded " .. modid .. " (" .. Extensions.loaded[modid].count .. " achievements)")
    return true
end

function Extensions.loadFile(path)
    local fn, err = loadfile(path)
    if not fn then return false, "cannot load " .. path .. ": " .. tostring(err) end
    local ok, spec = pcall(fn)
    if not ok then return false, "error in " .. path .. ": " .. tostring(spec) end
    return Extensions.register(spec)
end

-- Directory listing WITHOUT starting a process. (io.popen("dir /b") opened a cmd.exe window on every call and
-- stole the game's focus.) Order of attempts:
--   1. UE4SS IterateGameDirectories() (native, no process): walk to `dir`, list its subfolders and files
--   2. for the Mods folder: the mod names in UE4SS's mods.txt
--   3. for any folder: an `index.txt` inside it, one name per line
-- Returns an array of names (folders and files).
local function norm(p) return (p:gsub("\\", "/"):gsub("/+$", ""):lower()) end

local function ue4ssList(dir)
    if type(IterateGameDirectories) ~= "function" then return nil end
    local ok, res = pcall(function()
        local node = IterateGameDirectories()
        local rootPath = node and node.__absolute_path and norm(tostring(node.__absolute_path))
        if not rootPath then return nil end
        local target = norm(dir)
        if target:sub(1, #rootPath) ~= rootPath then
            -- the root may be a parent: climb by name from the game root's children
            return nil
        end
        for seg in target:sub(#rootPath + 2):gmatch("[^/]+") do
            local nextNode
            for k, v in pairs(node) do
                if type(k) == "string" and k:sub(1, 2) ~= "__" and k:lower() == seg then nextNode = v; break end
            end
            if not nextNode then return nil end
            node = nextNode
        end
        local out = {}
        for k in pairs(node) do
            if type(k) == "string" and k:sub(1, 2) ~= "__" then out[#out + 1] = k end
        end
        for _, f in ipairs(node.__files or {}) do
            local name = f.__name or (f.__absolute_path and tostring(f.__absolute_path):match("([^/\\]+)$"))
            if name then out[#out + 1] = tostring(name) end
        end
        return out
    end)
    if ok then return res end
end

local function readLines(path)
    local f = io.open(path, "r")
    if not f then return nil end
    local out = {}
    for line in f:lines() do out[#out + 1] = line end
    f:close()
    return out
end

function Extensions.defaultLister(dir)
    local listed = ue4ssList(dir)
    if listed and #listed > 0 then return listed end
    local out, seen = {}, {}
    local function add(n) n = n and n:match("^%s*(.-)%s*$"); if n and n ~= "" and not seen[n] then seen[n] = true; out[#out + 1] = n end end
    local sep = dir:match("[/\\]$") and "" or "/"
    for _, line in ipairs(readLines(dir .. sep .. "mods.txt") or {}) do      -- "ModName : 1"
        if not line:match("^%s*;") then add(line:match("^%s*([^:;]+)%s*:")) end
    end
    for _, line in ipairs(readLines(dir .. sep .. "index.txt") or {}) do add(line) end
    return out
end

local function exists(path) local f = io.open(path, "r"); if f then f:close(); return true end end

-- Scan: <ownDir>extensions/*.lua  and  <modsDir>/<AnyMod>/pd3ach_extension.lua.  Safe to call repeatedly:
-- already-loaded and already-rejected files are skipped. ownDir/modsDir end with a path separator.
function Extensions.scan(ownDir, modsDir, ownName, lister)
    lister = lister or Extensions.defaultLister
    Extensions._seen = Extensions._seen or {}
    local function try(path)
        if Extensions._seen[path] then return end
        Extensions._seen[path] = true
        local ok, err = Extensions.loadFile(path)
        if not ok then log(tostring(err)) end
    end
    for _, f in ipairs(lister(ownDir .. "extensions")) do
        if f:match("%.lua$") then try(ownDir .. "extensions/" .. f) end
    end
    for _, mod in ipairs(lister(modsDir)) do
        if mod ~= ownName then
            local path = modsDir .. mod .. "/pd3ach_extension.lua"
            if exists(path) then try(path) end
        end
    end
end

-- Bridge events sent from other mods' own Lua states (see sdk/PD3AchClient.lua).
function Extensions.pollMailbox(getVar)
    local ids = {}
    for modid in pairs(Extensions.loaded) do ids[#ids + 1] = modid end
    Mailbox.poll(ids, getVar, function(modid, name, payload)
        if name:sub(1, #modid + 1) ~= modid .. "." then
            log("dropped event '" .. name .. "' from " .. modid .. " (must be named '" .. modid .. ".*')")
            return
        end
        Events.emit(name, payload)
    end)
end

function Extensions.reset() Extensions.loaded, Extensions.failed, Extensions._seen = {}, {}, nil; Mailbox.reset() end

return Extensions
