-- In-game discovery tools (phase 2). Pure string logic is unit-tested; engine calls go through game/ue.lua.
local Discover = { MAX_TRACE = 500, _counts = {}, _order = {}, tracing = false }

-- "Function /Script/Mod.Class:Func" -> "/Script/Mod.Class:Func" ; nil if not a function
function Discover.pathFromFullName(full)
    local p = full:match("^Function%s+(%S+:%S+)$")
    return p
end

function Discover.matches(name, keywords)
    local l = name:lower()
    for _, k in ipairs(keywords) do if l:find(k:lower(), 1, true) then return k end end
end

-- Collect hook-path candidates for functions whose name matches a keyword, grouped by keyword.
-- Skips engine/UMG noise (/Script/Engine., /Script/UMG., /Script/Slate...) to keep the list readable.
local NOISE = { "/Script/Engine.", "/Script/UMG.", "/Script/SlateCore.", "/Script/Slate.", "/Script/CoreUObject.",
                "/Script/Niagara", "/Script/AIModule.", "/Script/GameplayAbilities.", "/Script/EnhancedInput." }
function Discover.collect(ue, keywords, includeNoise)
    local byKw, seen = {}, {}
    ue.forEachObject(function(full)
        local path = Discover.pathFromFullName(full)
        if not path or seen[path] then return end
        if not includeNoise then for _, n in ipairs(NOISE) do if path:sub(1, #n) == n then return end end end
        local kw = Discover.matches(path:match(":(.+)$") or path, keywords)
        if kw then seen[path] = true; byKw[kw] = byKw[kw] or {}; table.insert(byKw[kw], path) end
    end)
    return byKw
end

function Discover.scan(ue, keywords, outPath)
    local byKw = Discover.collect(ue, keywords)
    local out, total = {}, 0
    for _, k in ipairs(keywords) do
        local list = byKw[k]
        if list then
            table.sort(list)
            out[#out + 1] = "## " .. k .. " (" .. #list .. ")"
            for _, p in ipairs(list) do out[#out + 1] = p end
            total = total + #list
        end
    end
    ue.writeFile(outPath, table.concat(out, "\n") .. "\n")
    ue.log(string.format("discovery: %d candidate functions -> %s", total, outPath))
    return total
end

-- Never auto-hook these keyword matches: huge, menu-only or spammy (UpdateCooldownValue fired ~15,000x/heist).
Discover.EXCLUDE = { "CheatManager", "MainMenu", "ServerBrowser", "BndEvt__", "ExecuteUbergraph", "SequenceEvent",
                     "UpdateCooldownValue", "OnCooldownProgressChanged", "/Game/DLCs/", "Social", "Lobby", "Party",
                     "Purchase", "Blackmarket", "Skills", "Overskill", "Overkill" }

local function excluded(path)
    for _, e in ipairs(Discover.EXCLUDE) do if path:find(e, 1, true) then return true end end
end

-- One argument as a short readable string (objects by full name, primitives by value).
function Discover.describe(ue, v)
    v = ue.unwrap(v)
    local t = type(v)
    if t == "number" or t == "boolean" or t == "string" then return t .. ":" .. tostring(v) end
    local ok, name = pcall(function() return v:GetFullName() end)
    if ok and name then return "obj:" .. name end
    local ok2, str = pcall(function() return v:ToString() end)
    if ok2 and str then return "str:" .. str end
    return t
end

local function installTrace(ue, path, maxSamples)
    return pcall(ue.registerHook, path, function(self, ...)
        if not Discover.tracing then return end
        local c = Discover._counts[path]
        if not c then c = { n = 0, first = ue.now(), samples = {} }; Discover._counts[path] = c; Discover._order[#Discover._order + 1] = path end
        c.n = c.n + 1; c.last = ue.now()
        if #c.samples < maxSamples then
            local parts = { "self=" .. Discover.describe(ue, self) }
            local args = { ... }
            for i = 1, math.min(select("#", ...), 6) do parts[#parts + 1] = "a" .. i .. "=" .. Discover.describe(ue, args[i]) end
            c.samples[#c.samples + 1] = string.format("t=%.1fs  %s", ue.now(), table.concat(parts, "  "))
        end
    end)
end

-- Trace in two tiers: `probes` (a curated list of exact paths, always hooked, failures are reported) and keyword
-- matches (up to MAX_TRACE, minus EXCLUDE). Records call counts and the arguments of the first calls.
function Discover.startTrace(ue, keywords, probes)
    Discover._counts, Discover._order, Discover._failed = {}, {}, {}
    local hooked, seen = 0, {}
    for _, path in ipairs(probes or {}) do
        seen[path] = true
        if installTrace(ue, path, 3) then hooked = hooked + 1 else Discover._failed[#Discover._failed + 1] = path end
    end
    local kw, n = Discover.collect(ue, keywords), 0
    local flat = {}
    for _, list in pairs(kw) do for _, path in ipairs(list) do if not seen[path] and not excluded(path) then flat[#flat + 1] = path end end end
    table.sort(flat)  -- deterministic
    for _, path in ipairs(flat) do
        if n >= Discover.MAX_TRACE then break end
        if installTrace(ue, path, 2) then n = n + 1 end
    end
    Discover.tracing = true
    ue.log(string.format("trace started: %d probes (%d not hookable), %d keyword functions (of %d candidates)",
        hooked, #Discover._failed, n, #flat))
    return hooked + n
end

-- Functions in the order they FIRST fired, with counts and sample arguments.
function Discover.stopTrace(ue, outPath)
    Discover.tracing = false
    local out = {}
    if #Discover._failed > 0 then
        out[#out + 1] = "### PROBES THAT COULD NOT BE HOOKED (" .. #Discover._failed .. ")"
        for _, p in ipairs(Discover._failed) do out[#out + 1] = "   " .. p end
        out[#out + 1] = ""
    end
    out[#out + 1] = "### FIRED (in order of first call)"
    for _, p in ipairs(Discover._order) do
        local c = Discover._counts[p]
        out[#out + 1] = string.format("%6d calls  t=%.1fs  %s", c.n, c.first, p)
        for _, smp in ipairs(c.samples) do out[#out + 1] = "          " .. smp end
    end
    ue.writeFile(outPath, table.concat(out, "\n") .. "\n")
    ue.log("trace: " .. #Discover._order .. " functions fired -> " .. outPath)
    return #Discover._order
end

-- All functions of every class whose name contains one of `patterns` (e.g. "SBZPlayerState").
function Discover.classDump(ue, patterns, outPath)
    local byClass = {}
    ue.forEachObject(function(full)
        local path = Discover.pathFromFullName(full)
        if not path then return end
        local class, fn = path:match("^(.-):(.+)$")
        local short = class and class:match("([^%.]+)$")
        if short and Discover.matches(short, patterns) then
            byClass[class] = byClass[class] or {}
            table.insert(byClass[class], fn)
        end
    end)
    local names, out = {}, {}
    for c in pairs(byClass) do names[#names + 1] = c end
    table.sort(names)
    for _, c in ipairs(names) do
        table.sort(byClass[c])
        out[#out + 1] = "## " .. c
        for _, fn in ipairs(byClass[c]) do out[#out + 1] = "  " .. fn end
    end
    ue.writeFile(outPath, table.concat(out, "\n") .. "\n")
    ue.log(string.format("class dump: %d classes -> %s", #names, outPath))
    return #names
end

return Discover
