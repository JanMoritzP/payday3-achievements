-- DEBUG tab: what game data is collected, what is still missing and what to do in-game to collect it.
-- Built from the achievements themselves (which events + payload fields they need), the hook table, and the live
-- collection in game/collect.lua (saved as collected.lua: that file is what to send for the next round of work).
-- Rows use the same shape as ui/viewmodel.lua rows, plus label/labelStyle (tile corner) and action (no tracking).
local Registry = require("core.registry")
local HookDefs = require("game.hookdefs")
local Hooks    = require("game.hooks")
local HookLog  = require("game.hooklog")
local Collect  = require("game.collect")
local Catalog  = require("game.catalog")
local Heists   = require("achievements.heists")
local Weapons  = require("achievements.weapons")

local DM = {}

-- What each event must deliver, and what to do in-game to make it fire.
DM.EVENTS = {
    ["enemy.killed"]          = { hint = "Kill enemies: guards, cops, specials, headshots, Overkill weapon",
                                  fields = { "headshot", "enemyType", "weapon", "overkill", "explosive" } },
    ["heist.completed"]       = { hint = "Finish a heist (try stealth and loud, different difficulties)",
                                  fields = { "heist", "difficulty", "stealth", "downs", "duration", "bags", "civiliansAlive" } },
    ["loot.secured"]          = { hint = "Secure loot bags of every type",       fields = { "value", "bag", "heist" } },
    ["bag.secured"]           = { hint = "Secure a loot bag",                    fields = {} },
    ["player.downed"]         = { hint = "Get downed once",                      fields = {} },
    ["player.revived"]        = { hint = "Revive a teammate",                    fields = {} },
    ["interaction.completed"] = { hint = "Fix a drill, hack a PC, lockpick a door, answer a pager, open a safe, trade a hostage",
                                  fields = { "kind", "class", "heist" } },
    ["door.shot"]             = { hint = "Shoot a locked door open",             fields = { "door" } },
    ["throwable.affected"]    = { hint = "Flash / smoke enemies. NO HOOK YET: record with F10 while throwing",
                                  fields = { "throwable", "count" } },
}
local DERIVED = { ["kill.streak"] = "enemy.killed" }   -- computed by the mod, needs no own hook

local L = { done = { "COLLECTED", "unlocked" }, hooked = { "HOOKED", "tileCat" }, waiting = { "WAITING", "tileCat" },
            missing = { "MISSING", "warn" }, info = { "", "tileCat" } }

local function row(cat, id, name, desc, text, state, label)
    local l = L[state] or L.info
    return { id = "dbg:" .. id, name = name, description = desc or "", text = text or "", category = cat,
             showBar = false, fraction = state == "done" and 1 or 0, status = "active", completed = false, tracked = false,
             label = label or l[1], labelStyle = l[2], collected = state == "done", action = "noop" }
end
local function short(path) return (path:match("%.([%w_]+:[%w_]+)$") or path) end
local function clip(s, n) s = tostring(s or ""); return #s > n and (s:sub(1, n - 1) .. "~") or s end
local function count(t) local n = 0; for _ in pairs(t or {}) do n = n + 1 end; return n end

-- events the achievements use -> number of achievements per event
local function usedEvents()
    local used = {}
    for _, d in ipairs(Registry.list()) do
        if not d.event:match("^achievement%.") then used[d.event] = (used[d.event] or 0) + 1 end
    end
    return used
end

local function sections()
    local S = {}
    local used = usedEvents()
    local defsByEvent = {}
    for _, d in ipairs(HookDefs.defs) do defsByEvent[d.event] = d end
    local hookedByEvent = {}
    for _, r in ipairs(Hooks.registered) do hookedByEvent[r.event] = hookedByEvent[r.event] or {}; table.insert(hookedByEvent[r.event], r.path) end
    local function firedPath(event)
        for k in pairs(HookLog.seen) do
            local e, p = k:match("^(.-) | (.+)$")
            if e == event then return p end
        end
    end

    -- Events
    local ev, names = {}, {}
    for e in pairs(used) do names[#names + 1] = e end
    table.sort(names)
    local evDone = 0
    for _, e in ipairs(names) do
        local info = DM.EVENTS[e] or {}
        local src = DERIVED[e]
        local fired = firedPath(src or e)
        local def = defsByEvent[src or e]
        local state, desc
        if fired then
            state = "done"
            local a = Collect.data.args[fired]
            desc = a and a.samples[1] and clip(short(fired) .. ": " .. a.samples[1], 140) or short(fired)
        elseif hookedByEvent[src or e] then state, desc = "hooked", "Hooked, not fired yet. " .. (info.hint or "")
        elseif def and #def.candidates > 0 then state, desc = "waiting", "Hook not installed yet (heist classes load in a heist). " .. (info.hint or "")
        else state, desc = "missing", "No game function known yet. " .. (info.hint or "") end
        if state == "done" then evDone = evDone + 1 end
        ev[#ev + 1] = row("Events", "ev:" .. e, e .. (src and ("  (from " .. src .. ")") or ""), desc, used[e] .. " achievements", state)
    end
    S[#S + 1] = { title = "Events", rows = ev, done = evDone, total = #names,
                  what = "Game events the achievements listen to" }

    -- Fields
    local fl, fDone, fTotal = {}, 0, 0
    for _, e in ipairs(names) do
        local info = DM.EVENTS[DERIVED[e] and "x" or e] or {}
        for _, f in ipairs(info.fields or {}) do
            fTotal = fTotal + 1
            local got = (Collect.data.fields[e] or {})[f]
            if got then fDone = fDone + 1 end
            fl[#fl + 1] = row("Fields", "f:" .. e .. "." .. f, e .. " . " .. f,
                got and ("e.g. " .. clip(got.sample, 120)) or info.hint, got and (got.n .. " times") or "", got and "done" or "missing")
        end
    end
    S[#S + 1] = { title = "Fields", rows = fl, done = fDone, total = fTotal, what = "Details each event must carry" }

    -- Function arguments (every hooked function that fired)
    local ar, paths = {}, {}
    for p in pairs(Collect.data.args) do paths[#paths + 1] = p end
    table.sort(paths)
    for _, p in ipairs(paths) do
        local a = Collect.data.args[p]
        ar[#ar + 1] = row("Arguments", "a:" .. p, short(p), clip(a.samples[1], 150), a.n .. " calls", "done")
    end
    local hooked = 0
    for _ in ipairs(Hooks.registered) do hooked = hooked + 1 end
    S[#S + 1] = { title = "Arguments", rows = ar, done = #paths, total = math.max(#paths, hooked),
                  what = "Parameters of every hooked function that fired" }

    -- Heist map folders
    local maps, mDone = {}, 0
    local seenFor = {}
    for folder, v in pairs(Collect.values("map")) do
        if v.heist and v.heist ~= "?" then seenFor[v.heist] = folder end
    end
    for _, h in ipairs(Heists.HEISTS) do
        local f = seenFor[h.id]
        if f then mDone = mDone + 1 end
        maps[#maps + 1] = row("Heist maps", "m:" .. h.id, h.name, f and ("map folder " .. f) or ("Play " .. h.name .. " (any difficulty)"),
            "", f and "done" or "missing")
    end
    for folder, v in pairs(Collect.values("map")) do
        if v.heist == "?" then
            maps[#maps + 1] = row("Heist maps", "m?:" .. folder, "Unknown folder " .. folder, "Tell me which heist this is", "", "missing", "UNKNOWN")
        end
    end
    S[#S + 1] = { title = "Heist maps", rows = maps, done = mDone, total = #Heists.HEISTS, what = "Which map folder is which heist" }

    -- Difficulty index order
    local df, dDone = {}, 0
    local seenIdx = Collect.values("difficulty")
    for i = 0, 3 do
        local v = seenIdx[tostring(i)]
        if v then dDone = dDone + 1 end
        df[#df + 1] = row("Difficulty", "d:" .. i, "Index " .. i,
            v and ("seen on " .. tostring(v.heist) .. "; currently read as " .. tostring(v.assumed) .. ". Correct?")
              or "Finish a heist on each difficulty and note which one you played", "", v and "done" or "missing")
    end
    S[#S + 1] = { title = "Difficulty", rows = df, done = dDone, total = 4, what = "Game difficulty index -> name" }

    -- Bag types needed by heist-specific achievements
    local bg, bDone, bTotal = {}, 0, 0
    local bags = Collect.values("bag")
    local matched = {}
    for _, h in ipairs(Heists.HEISTS) do
        for _, s in ipairs(h.special or {}) do
            if s.kind == "bags" then
                bTotal = bTotal + 1
                local hit
                for key, v in pairs(bags) do
                    if v.heist == h.id then
                        for _, pat in ipairs(s.match) do
                            if tostring(v.bag):lower():find(pat) then hit = v.bag; matched[key] = true end
                        end
                    end
                end
                if hit then bDone = bDone + 1 end
                bg[#bg + 1] = row("Bag types", "b:" .. h.id .. ":" .. s.id, h.name .. ": " .. s.name,
                    hit and ("bag type " .. hit) or ("Secure one on " .. h.name .. " (" .. s.desc .. ")"), "", hit and "done" or "missing")
            end
        end
    end
    for key, v in pairs(bags) do
        if not matched[key] then
            bg[#bg + 1] = row("Bag types", "b?:" .. key, tostring(v.bag), "seen on " .. tostring(v.heist) .. ", used by no achievement yet",
                (v.n or 1) .. " times", "info", "SEEN")
        end
    end
    S[#S + 1] = { title = "Bag types", rows = bg, done = bDone, total = bTotal, what = "Loot bag type names per heist" }

    -- Weapons
    local wp, wDone = {}, 0
    local classes = Collect.values("weapon")
    local byId = {}
    for tail, v in pairs(classes) do if v.id and v.id ~= "?" then byId[v.id] = tail end end
    for _, w in ipairs(Weapons.WEAPONS or {}) do
        local tail = byId[w.id]
        if tail then wDone = wDone + 1 end
        wp[#wp + 1] = row("Weapons", "w:" .. w.id, w.name, tail and ("class " .. tail) or ("Shoot an enemy with the " .. w.name), "",
            tail and "done" or "missing")
    end
    for tail, v in pairs(classes) do
        if not v.id or v.id == "?" then
            wp[#wp + 1] = row("Weapons", "w?:" .. tail, tail, "Unmapped weapon class" .. (v.overkill and " (Overkill)" or "") .. ": tell me its name",
                "", "missing", "UNMAPPED")
        end
    end
    S[#S + 1] = { title = "Weapons", rows = wp, done = wDone, total = #(Weapons.WEAPONS or {}), what = "Weapon class -> weapon" }

    -- Interactions
    local it, iDone = {}, 0
    local inter = Collect.values("interaction")
    local HINT = { drill = "Fix a jammed drill", hack = "Hack a computer", pager = "Answer a pager", lockpick = "Lockpick a door",
                   safe = "Open a safe", trade = "Trade a hostage" }
    for _, k in ipairs(HookDefs.INTERACTIONS) do
        local list = {}
        for cls, v in pairs(inter) do if v.kind == k.kind then list[#list + 1] = cls end end
        table.sort(list)
        if #list > 0 then iDone = iDone + 1 end
        it[#it + 1] = row("Interactions", "i:" .. k.kind, string.upper(k.kind),
            #list > 0 and ("classes: " .. clip(table.concat(list, ", "), 130)) or (HINT[k.kind] or k.kind), "", #list > 0 and "done" or "missing")
    end
    local others = {}
    for cls, v in pairs(inter) do if v.kind == "other" or v.kind == "tie" then others[#others + 1] = cls end end
    table.sort(others)
    for _, cls in ipairs(others) do
        it[#it + 1] = row("Interactions", "i?:" .. cls, cls, "kind: " .. inter[cls].kind .. " (seen " .. inter[cls].n .. "x on " .. tostring(inter[cls].heist) .. ")",
            "", "info", string.upper(inter[cls].kind))
    end
    S[#S + 1] = { title = "Interactions", rows = it, done = iDone, total = #HookDefs.INTERACTIONS, what = "Interaction kinds by object class" }

    -- Catalogue (everything the F10 recorder saw, rarest first)
    local ct = {}
    local entries = Catalog.entries()
    ct[1] = row("Catalogue", "c:help", Catalog.running and "RECORDING (F10 to stop)" or "Press F10 to record",
        "Records every game network event / notification while you play. Rarest first: rare = interesting.",
        #entries .. " functions", Catalog.running and "hooked" or "info", Catalog.running and "REC" or "F10")
    for _, e in ipairs(entries) do
        ct[#ct + 1] = row("Catalogue", "c:" .. e.path, short(e.path), clip(e.sample or "", 150), e.n .. " calls", "info", "")
    end
    S[#S + 1] = { title = "Catalogue", rows = ct, done = #entries, total = #entries, what = "All game events seen (F10 recorder)",
                  noCount = true }
    return S
end

-- filter: "all" | "inprogress" (= still missing) | "completed" (= collected). Returns pages: { {category, rows} }.
function DM.pages(filter, perPage)
    perPage = perPage or 12
    local S = sections()
    local overview = {}
    for _, s in ipairs(S) do
        local state = s.noCount and "info" or (s.done >= s.total and "done" or "missing")
        overview[#overview + 1] = row("Overview", "o:" .. s.title, s.title, s.what,
            s.noCount and (s.total .. " functions") or (s.done .. " / " .. s.total), state,
            s.noCount and "" or (s.done >= s.total and "DONE" or (s.total - s.done) .. " LEFT"))
    end
    table.insert(S, 1, { title = "Overview", rows = overview })
    local pages = {}
    for _, s in ipairs(S) do
        local rows = {}
        for _, r in ipairs(s.rows) do
            local keep = filter == "all" or s.title == "Overview" or (filter == "completed" and r.collected)
                or (filter == "inprogress" and not r.collected)
            if keep then rows[#rows + 1] = r end
        end
        local chunks = math.max(1, math.ceil(#rows / perPage))
        for c = 1, chunks do
            local part = {}
            for i = (c - 1) * perPage + 1, math.min(#rows, c * perPage) do part[#part + 1] = rows[i] end
            local title = "Debug: " .. s.title .. (chunks > 1 and (" " .. c .. "/" .. chunks) or "")
            if #part > 0 or c == 1 then pages[#pages + 1] = { category = title, rows = part } end
        end
    end
    return pages
end

-- One-line summary for logs / popups.
function DM.summary()
    local parts = {}
    for _, s in ipairs(sections()) do
        if not s.noCount then parts[#parts + 1] = s.title .. " " .. s.done .. "/" .. s.total end
    end
    return table.concat(parts, ", ")
end

return DM
