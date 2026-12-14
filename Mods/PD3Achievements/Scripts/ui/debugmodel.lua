-- DEBUG tab: what game data is collected, what is still missing and what to do in-game to collect it.
-- Built from the achievements themselves (which events they need), the event reference (game/events.lua: which
-- fields each event carries), the hook table, and the live collection in game/collect.lua (saved as collected.lua: that file is what to send for the next round of work).
-- Rows use the same shape as ui/viewmodel.lua rows, plus label/labelStyle (tile corner) and action (no tracking).
local Registry = require("core.registry")
local HookDefs = require("game.hookdefs")
local Hooks    = require("game.hooks")
local HookLog  = require("game.hooklog")
local Collect  = require("game.collect")
local Catalog  = require("game.catalog")
local Heists   = require("achievements.heists")
local Weapons  = require("achievements.weapons")
local Throwables = require("achievements.throwables")
local Stats    = require("achievements.stats")
local Combat   = require("achievements.combat")

local DM = {}

local Events   = require("game.events")   -- the event reference: fields, hints, status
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
        local info = Events.get(e) or {}
        local src = info.derived
        local fired = firedPath(src or e)
        if info.mod then fired = nil end
        local def = defsByEvent[src or e]
        local state, desc
        if fired then
            state = "done"
            local f = Collect.fn(fired)
            desc = f and f.samples[1] and clip(short(fired) .. ": " .. Collect.sampleText(f.samples[1]), 140) or short(fired)
        elseif hookedByEvent[src or e] then state, desc = "hooked", "Hooked, not fired yet. " .. (info.hint or "")
        elseif info.status == "nohook" or not def or #def.candidates == 0 then state, desc = "missing", "No game function known yet. " .. (info.hint or "")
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
        local info = Events.get(e) or {}
        for _, fd in ipairs(info.derived and {} or info.fields or {}) do
            local f = fd[1]
            fTotal = fTotal + 1
            local got = ((Collect.data.events[e] or {}).fields or {})[f]
            if got then fDone = fDone + 1 end
            fl[#fl + 1] = row("Fields", "f:" .. e .. "." .. f, e .. " . " .. f,
                got and ("values: " .. clip(table.concat(got.values, ", "), 120)) or (fd[3] .. " " .. (info.hint or "")),
                got and (got.n .. " times") or "", got and "done" or "missing")
        end
    end
    S[#S + 1] = { title = "Fields", rows = fl, done = fDone, total = fTotal, what = "Details each event must carry" }

    -- Function arguments (every hooked function that fired)
    local ar, paths = {}, {}
    for p, f in pairs(Collect.data.functions) do if f.src and f.src.hook then paths[#paths + 1] = p end end
    table.sort(paths)
    for _, p in ipairs(paths) do
        local f = Collect.fn(p)
        ar[#ar + 1] = row("Arguments", "a:" .. p, short(p), clip(Collect.signatureText(p, f) .. "  " .. Collect.sampleText(f.samples[1]), 150),
            f.n .. " calls", "done")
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

    -- Weapons: every weapon of achievements/weapons.lua with its game class (hookdefs WEAPON_BY_CLASS).
    -- COLLECTED = a kill / hit with it was recorded; MAPPED = class known, not used yet; GUESS = class mapped by
    -- elimination (confirm with one kill); MISSING = no game class known for it.
    local wp, wDone = {}, 0
    local classes = Collect.values("weapon")
    local seenId = {}
    for tail, v in pairs(classes) do if v.id and v.id ~= "?" then seenId[v.id] = tail end end
    local classOf = {}
    for tail, id in pairs(HookDefs.WEAPON_BY_CLASS or {}) do classOf[id] = tail end
    for _, w in ipairs(Weapons.WEAPONS or {}) do
        local seen, tail = seenId[w.id], classOf[w.id]
        local state, desc, label
        if seen then state, desc = "done", "class " .. seen .. " (used in game)"
        elseif tail and HookDefs.WEAPON_GUESS and HookDefs.WEAPON_GUESS[tail] then
            state, desc, label = "hooked", "class " .. tail .. " (probable, by elimination): kill with the " .. w.name .. " to confirm", "GUESS"
        elseif tail then state, desc, label = "hooked", "class " .. tail .. ": kill with the " .. w.name .. " once to confirm", "MAPPED"
        else state, desc = "missing", "No game class known: shoot an enemy with the " .. w.name end
        if seen then wDone = wDone + 1 end
        wp[#wp + 1] = row("Weapons", "w:" .. w.id, w.name .. "  [" .. tostring(w.cat) .. "]", desc, "", state, label)
    end
    for tail, v in pairs(classes) do
        if not v.id or v.id == "?" then
            wp[#wp + 1] = row("Weapons", "w?:" .. tail, tail, "Unmapped weapon class" .. (v.overkill and " (Overkill)" or "") .. ": tell me its name",
                "", "missing", "UNMAPPED")
        end
    end
    S[#S + 1] = { title = "Weapons", rows = wp, done = wDone, total = #(Weapons.WEAPONS or {}), what = "Weapon class -> weapon (used in game)" }

    -- Throwables (achievements/throwables.lua) by DamageCauser class (hookdefs THROWABLE_BY_CLASS)
    local th, tDone, tTotal = {}, 0, 0
    local tSeen = {}
    for tail, v in pairs(Collect.values("throwable")) do if v.id and v.id ~= "?" then tSeen[v.id] = tail end end
    local tClass = {}
    for tail, id in pairs(HookDefs.THROWABLE_BY_CLASS or {}) do tClass[id] = tClass[id] or tail end
    for _, list in ipairs({ Throwables.LETHAL or {}, Throwables.NONLETHAL or {} }) do
        for _, t in ipairs(list) do
            tTotal = tTotal + 1
            local seen, tail = tSeen[t.id], tClass[t.id]
            local state, desc, label
            if seen then state, desc = "done", "class " .. seen .. " (hit an enemy in game)"
            elseif tail then state, desc, label = "hooked", "class " .. tail .. ": hit an enemy with it once to confirm",
                (HookDefs.WEAPON_GUESS and HookDefs.WEAPON_GUESS[tail]) and "GUESS" or "MAPPED"
            else state, desc = "missing", "No game class known: hit an enemy with the " .. t.name end
            if seen then tDone = tDone + 1 end
            th[#th + 1] = row("Throwables", "t:" .. t.id, t.name, desc, "", state, label)
        end
    end
    S[#S + 1] = { title = "Throwables", rows = th, done = tDone, total = tTotal, what = "Throwable class -> throwable" }

    -- Game stat codes (stat.incremented, achievements/stats.lua)
    local sc, sDone = {}, 0
    local statsSeen = Collect.values("stat")
    local known = {}
    for _, st in ipairs(Stats.STATS or {}) do
        known[st.code] = true
        local v = statsSeen[st.code]
        if v then sDone = sDone + 1 end
        sc[#sc + 1] = row("Game stats", "s:" .. st.code, st.code, v and ("seen " .. (v.n or 1) .. "x, last on " .. tostring(v.heist))
            or ("Not seen yet: " .. st.describe(st.thresholds[1])), "", v and "done" or "missing")
    end
    for code, v in pairs(statsSeen) do
        if not known[code] then
            sc[#sc + 1] = row("Game stats", "s?:" .. code, code, "seen " .. (v.n or 1) .. "x (e.g. +" .. tostring(v.example) .. "), no achievement yet",
                "", "info", "NEW")
        end
    end
    S[#S + 1] = { title = "Game stats", rows = sc, done = sDone, total = #(Stats.STATS or {}), what = "The game's own stat codes" }

    -- Enemy types (combat.lua) by character class
    local en, eDone = {}, 0
    local chars = Collect.values("character")
    for _, t in ipairs(Combat.ENEMY_TYPES or {}) do
        local list = {}
        for cls, v in pairs(chars) do if v.type == t.key then list[#list + 1] = cls end end
        table.sort(list)
        if #list > 0 then eDone = eDone + 1 end
        en[#en + 1] = row("Enemy types", "e:" .. t.key, t.label, #list > 0 and ("classes: " .. clip(table.concat(list, ", "), 130))
            or ("Kill a " .. t.key), "", #list > 0 and "done" or "missing")
    end
    S[#S + 1] = { title = "Enemy types", rows = en, done = eDone, total = #(Combat.ENEMY_TYPES or {}), what = "Special enemy classes" }

    -- Heist state at the end of a mission (stealth detection: >= 2 counts as loud)
    local hs = {}
    for v, info in pairs(Collect.values("heist_state_end")) do
        hs[#hs + 1] = row("Heist state", "hs:" .. v, "State " .. v .. " at mission end",
            "seen on " .. tostring(info.heist) .. "; alarm noticed by the mod: " .. tostring(info.loudSeen) ..
            (tonumber(v) and tonumber(v) >= HookDefs.LOUD_STATE and " (counted as loud)" or " (counted as stealth)"), (info.n or 1) .. " times", "done")
    end
    S[#S + 1] = { title = "Heist state", rows = hs, done = #hs, total = math.max(#hs, 1),
                  what = "Finish a stealth and a loud heist: checks the stealth rule", noOverview = true }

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

    -- Catalogue (everything the automatic recorder saw, rarest first)
    local ct = {}
    local entries = Catalog.entries()
    local st = Catalog.state or {}
    local nb, ns = 0, 0
    for _ in pairs(st.banned or {}) do nb = nb + 1 end
    for _ in pairs(st.spam or {}) do ns = ns + 1 end
    local status, label, style
    if not Catalog.autoEnabled() then status, label, style = "Automatic recording is OFF (crashed 3 times while hooking; Ctrl+F10 starts it)", "OFF", "info"
    elseif Catalog.running then status, label, style = "Recording " .. Catalog.hooked .. " game functions (Ctrl+F10 pauses)", "REC", "hooked"
    elseif Catalog.hooked > 0 then status, label, style = "Recording paused (Ctrl+F10 resumes)", "PAUSED", "info"
    else status, label, style = "Recording starts shortly after the game loads", "WAIT", "info" end
    ct[1] = row("Catalogue", "c:help", status,
        string.format("Every game network event / notification, rarest first (rare = interesting). %d never hooked (crash), %d ignored (too chatty).", nb, ns),
        #entries .. " functions", style, label)
    for _, e in ipairs(entries) do
        ct[#ct + 1] = row("Catalogue", "c:" .. e.path, short(e.path), clip(e.sample or "", 150), e.n .. " calls", "info", "")
    end
    S[#S + 1] = { title = "Catalogue", rows = ct, done = #entries, total = #entries, what = "All game events seen (automatic recorder)",
                  noCount = true }
    return S
end

-- filter: "all" | "inprogress" (= still missing) | "completed" (= collected). Returns pages: { {category, rows} }.
function DM.pages(filter, perPage)
    perPage = perPage or 12
    local S = sections()
    local overview = {}
    for _, s in ipairs(S) do
        if s.noOverview then goto continue end
        local state = s.noCount and "info" or (s.done >= s.total and "done" or "missing")
        overview[#overview + 1] = row("Overview", "o:" .. s.title, s.title, s.what,
            s.noCount and (s.total .. " functions") or (s.done .. " / " .. s.total), state,
            s.noCount and "" or (s.done >= s.total and "DONE" or (s.total - s.done) .. " LEFT"))
        ::continue::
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
