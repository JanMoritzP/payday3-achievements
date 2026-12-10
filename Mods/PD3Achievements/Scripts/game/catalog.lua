-- Catalogue recorder (F10 on / off): "show me everything that happens", so achievements can be picked from it.
-- Hooks the game's NETWORK EVENTS and notifications in /Script/Starbreeze: functions named Multicast_*, Client_*,
-- OnRep_* and BP_On*. Those are, by design, "something happened" calls on the game thread (no animation graph /
-- worker-thread functions, which were the suspected cause of an earlier crash when tracing everything).
-- Every function that fires is counted with the arguments of its first calls; the result is merged into
-- collected.lua (DEBUG tab -> Catalogue, rarest first) when recording stops, and written to catalog.txt every
-- few seconds while it runs (survives a crash).
local Discover = require("game.discover")
local Collect  = require("game.collect")

local Catalog = { running = false, MAX = 1500, hooked = 0 }

Catalog.PREFIXES = { "Multicast_", "Client_", "OnRep_", "BP_On" }
-- Never hook these (spam, cosmetics, menus, movement, audio, cheats).
Catalog.EXCLUDE = { "Anim", "Montage", "Tick", "Movement", "Move", "Camera", "Sound", "Audio", "Voice", "VO_", "Cosmetic",
                    "Effect", "FX", "Particle", "Niagara", "Cheat", "MainMenu", "Lobby", "Party", "Social", "Store",
                    "Purchase", "Blackmarket", "Inventory", "Loadout", "Customiz", "Preview", "Matchmaking", "Voip",
                    "Ping", "Spectat", "Replay", "Debug", "Async", "Thread" }

local function wanted(path)
    if path:sub(1, 20) ~= "/Script/Starbreeze." then return false end
    local fn = path:match(":(.+)$") or ""
    local ok = false
    for _, p in ipairs(Catalog.PREFIXES) do if fn:sub(1, #p) == p then ok = true; break end end
    if not ok then return false end
    for _, e in ipairs(Catalog.EXCLUDE) do if path:find(e, 1, true) then return false end end
    return true
end
Catalog.wanted = wanted

function Catalog.paths(ue)
    local list, seen = {}, {}
    ue.forEachObject(function(full)
        local path = Discover.pathFromFullName(full)
        if path and not seen[path] and wanted(path) then seen[path] = true; list[#list + 1] = path end
    end)
    table.sort(list)
    if #list > Catalog.MAX then
        ue.log(string.format("catalogue: %d functions match, hooking the first %d", #list, Catalog.MAX))
        for i = #list, Catalog.MAX + 1, -1 do list[i] = nil end
    end
    return list
end

-- Merge what the running/finished recording saw into collected.lua.
local function merge()
    for _, path in ipairs(Discover._order or {}) do
        local c = Discover._counts[path]
        if c and not c.merged then
            Collect.catalog(path, c.n, c.samples[1])
            c.merged = c.n
        elseif c and c.n > c.merged then
            Collect.catalog(path, c.n - c.merged, nil)
            c.merged = c.n
        end
    end
end

function Catalog.toggle(ue, outPath, hookedPath)
    if not Catalog.running then
        local list = Catalog.paths(ue)
        Catalog.hooked = Discover.startTrace(ue, {}, list, outPath, hookedPath)
        Catalog.running = true
        ue.log("catalogue recording ON: " .. Catalog.hooked .. " functions hooked (F10 again to stop)")
    else
        Catalog.running = false
        Discover.stopTrace(ue, outPath)
        merge()
        Collect.save()
        ue.log("catalogue recording OFF: " .. #(Discover._order or {}) .. " different functions fired")
    end
    return Catalog.running
end

-- Live view for the DEBUG page: saved catalogue + what the current recording saw.
function Catalog.entries()
    local out, byPath = {}, {}
    for path, e in pairs(Collect.data.catalog or {}) do
        byPath[path] = { path = path, n = e.n, sample = e.sample }
        out[#out + 1] = byPath[path]
    end
    if Catalog.running then
        for _, path in ipairs(Discover._order or {}) do
            local c = Discover._counts[path]
            local e = byPath[path]
            if not e then e = { path = path, n = 0, sample = c.samples[1] }; byPath[path] = e; out[#out + 1] = e end
            e.n = e.n + (c.n - (c.merged or 0))
        end
    end
    table.sort(out, function(a, b) if a.n ~= b.n then return a.n < b.n end return a.path < b.path end)
    return out
end

return Catalog
