-- In-game discovery tools (phase 2). Pure string logic is unit-tested; engine calls go through game/ue.lua.
local Discover = { MAX_TRACE = 300, _counts = {}, _order = {}, tracing = false }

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

-- Hook every keyword-matching function (up to MAX_TRACE) just to count calls while you play.
function Discover.startTrace(ue, keywords)
    local byKw = Discover.collect(ue, keywords)
    local n = 0
    Discover._counts, Discover._order = {}, {}
    for _, list in pairs(byKw) do
        for _, path in ipairs(list) do
            if n >= Discover.MAX_TRACE then break end
            local ok = pcall(ue.registerHook, path, function(self, ...)
                if not Discover.tracing then return end
                local c = Discover._counts[path]
                if not c then c = { n = 0, first = ue.now() }; Discover._counts[path] = c; Discover._order[#Discover._order + 1] = path end
                c.n = c.n + 1; c.last = ue.now()
            end)
            if ok then n = n + 1 end
        end
    end
    Discover.tracing = true
    ue.log("trace started on " .. n .. " functions; perform the action, then stop the trace")
    return n
end

-- Functions in the order they FIRST fired, with counts. Rare + well-timed ones are your event.
function Discover.stopTrace(ue, outPath)
    Discover.tracing = false
    local out = {}
    for _, p in ipairs(Discover._order) do
        local c = Discover._counts[p]
        out[#out + 1] = string.format("%6d calls  t=%.1fs  %s", c.n, c.first, p)
    end
    ue.writeFile(outPath, table.concat(out, "\n") .. "\n")
    ue.log("trace: " .. #out .. " functions fired -> " .. outPath)
    return #out
end

return Discover
