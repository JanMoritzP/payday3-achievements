-- Wiki generator: turns collected game data (wiki/data/*.lua, copies of collected.lua) + the event reference
-- (game/events.lua) + the hook table (game/hookdefs.lua) + the achievements into Markdown pages under wiki/.
-- Run: python3 tools/build_wiki.py   (no game needed). Pages are generated: edit the sources, not the .md files.
--
-- wiki/data/ holds ONE file per install (each collected.lua is already cumulative across that install's sessions):
-- replace a file with the newer copy, never add the same install twice.
local Storage  = require("core.storage")
local Collect  = require("game.collect")
local Events   = require("game.events")
local HookDefs = require("game.hookdefs")
local Heists   = require("achievements.heists")
local Weapons  = require("achievements.weapons")
local Core     = require("core")

local W = {}

-- ------------------------------------------------------------------ merge snapshots
local function addCount(dst, src) for k, v in pairs(src or {}) do dst[k] = (dst[k] or 0) + v end end
local function minDate(a, b) if not a then return b end; if not b then return a end; return a < b and a or b end
local function maxDate(a, b) if not a then return b end; if not b then return a end; return a > b and a or b end

-- Recordings made before a map folder was known name the heist "map:<folder>" (e.g. "map:Murk" before Murk was
-- added to Turbid Station): rename those to the heist id when the folder is known now.
local function fixHeist(id)
    if type(id) ~= "string" then return id end
    local folder = id:match("^map:(.+)$")
    return folder and Heists.heistForMap(folder) or id
end
local function fixKeys(t)
    if type(t) ~= "table" then return t end
    local out = {}
    for k, v in pairs(t) do local nk = fixHeist(k); out[nk] = (out[nk] or 0) + v end
    return out
end
W.fixHeist = fixHeist

function W.merge(snapshots)
    local d = { meta = { installs = #snapshots, sessions = 0 }, functions = {}, events = {}, values = {}, missions = {} }
    for _, s in ipairs(snapshots) do
        if not (s.meta and s.meta.version) then s = Collect.migrate(s) end
        d.meta.sessions = d.meta.sessions + (s.meta.sessions or 0)
        d.meta.first, d.meta.last = minDate(d.meta.first, s.meta.first), maxDate(d.meta.last, s.meta.last)
        for path, f in pairs(s.functions or {}) do
            local m = d.functions[path]
            if not m then m = { n = 0, src = {}, heists = {}, samples = {} }; d.functions[path] = m end
            m.n = m.n + (f.n or 0)
            for k in pairs(f.src or {}) do m.src[k] = true end
            if not m.params and f.params then m.params = f.params end
            addCount(m.heists, fixKeys(f.heists))
            for _, smp in ipairs(f.samples or {}) do
                if #m.samples < 12 then smp.heist = fixHeist(smp.heist); m.samples[#m.samples + 1] = smp end
            end
            m.first, m.last = minDate(m.first, f.first), maxDate(m.last, f.last)
        end
        for name, e in pairs(s.events or {}) do
            local m = d.events[name]
            if not m then m = { n = 0, heists = {}, fields = {} }; d.events[name] = m end
            m.n = m.n + (e.n or 0)
            addCount(m.heists, fixKeys(e.heists))
            for k, f in pairs(e.fields or {}) do
                local mf = m.fields[k]
                if not mf then mf = { n = 0, types = {}, values = {} }; m.fields[k] = mf end
                mf.n = mf.n + (f.n or 0)
                for t in pairs(f.types or {}) do mf.types[t] = true end
                for _, v in ipairs(f.values or {}) do
                    local seen = false
                    for _, x in ipairs(mf.values) do if x == v then seen = true end end
                    if not seen and #mf.values < 10 then mf.values[#mf.values + 1] = v end
                end
            end
        end
        for kind, list in pairs(s.values or {}) do
            d.values[kind] = d.values[kind] or {}
            for key, v in pairs(list) do
                local m = d.values[kind][key]
                if not m then
                    m = {}; for a, b in pairs(v) do m[a] = b end; m.n = 0; d.values[kind][key] = m
                    m.heist = fixHeist(m.heist)
                    if kind == "map" and m.heist == "?" then m.heist = Heists.heistForMap(key) or "?" end
                end
                m.n = m.n + (v.n or 0)
            end
        end
        for _, ms in ipairs(s.missions or {}) do ms.heist = fixHeist(ms.heist); d.missions[#d.missions + 1] = ms end
    end
    table.sort(d.missions, function(a, b) return (a.date or "") < (b.date or "") end)
    return d
end

-- ------------------------------------------------------------------ helpers
local function sorted(t, cmp) local k = {}; for x in pairs(t or {}) do k[#k + 1] = x end; table.sort(k, cmp); return k end
local function esc(s) return (Collect.redact(tostring(s or "")):gsub("|", "\\|"):gsub("\n", " ")) end
local function code(s) return "`" .. tostring(s):gsub("`", "'") .. "`" end
local function short(path) return path:match("%.([%w_]+:[%w_]+)$") or path end
local function classOf(path) return path:match("%.([%w_]+):") or "?" end
local HEIST_NAME = {}
for _, h in ipairs(Heists.HEISTS) do HEIST_NAME[h.id] = h.name end
local function heistName(id) return HEIST_NAME[id] or id end
local function heistList(heists, max)
    local keys = sorted(heists, function(a, b) return (heists[a] or 0) > (heists[b] or 0) end)
    local out = {}
    for i, k in ipairs(keys) do
        if i > (max or 99) then out[#out + 1] = "+" .. (#keys - i + 1) .. " more"; break end
        out[#out + 1] = heistName(k) .. " (" .. heists[k] .. ")"
    end
    return table.concat(out, ", ")
end
local STATUS = { verified = "verified", partial = "partly verified", unverified = "UNVERIFIED", nohook = "NO HOOK YET" }

-- event -> hooked game functions; event -> achievements using it
local function hookPaths()
    local m = {}
    for _, def in ipairs(HookDefs.defs) do
        m[def.event] = m[def.event] or {}
        for _, c in ipairs(def.candidates or {}) do m[def.event][#m[def.event] + 1] = c.path end
    end
    return m
end
local function achievementsByEvent()
    local m = {}
    for _, d in ipairs(Core.Registry.list()) do m[d.event] = (m[d.event] or 0) + 1 end
    return m
end

-- ------------------------------------------------------------------ pages
local function pageEvents(d, classes)
    local L = {}
    local function add(s) L[#L + 1] = s end
    local hooks, used = hookPaths(), achievementsByEvent()
    add("# Events")
    add("")
    add("Every event PD3Achievements emits. Listen to them from another mod with `api.on(name, fn)` in an extension's")
    add("`setup(api)` (see [EXTENSIONS.md](../EXTENSIONS.md)); `api.events()` returns this reference as a table.")
    add("Source of truth: `game/events.lua` (descriptions) and `game/hookdefs.lua` (game functions). Observed data comes")
    add("from real play sessions (`wiki/data/`).")
    add("")
    add("| Status | Meaning |"); add("|---|---|")
    add("| verified | fired in-game, payload checked |"); add("| partly verified | fires in-game, fields marked ? are guesses |")
    add("| UNVERIFIED | written from function names, never seen firing |"); add("| NO HOOK YET | no game function known |")
    local groups, byGroup = {}, {}
    for _, e in ipairs(Events.list) do
        if not byGroup[e.group] then byGroup[e.group] = {}; groups[#groups + 1] = e.group end
        table.insert(byGroup[e.group], e)
    end
    add("")
    for _, g in ipairs(groups) do
        add("- **" .. g .. "**: " .. (function()
            local x = {}; for _, e in ipairs(byGroup[g]) do x[#x + 1] = "[" .. e.name .. "](#" .. e.name:gsub("%.", "") .. ")" end
            return table.concat(x, ", ") end)())
    end
    for _, g in ipairs(groups) do
        add(""); add("## " .. g)
        for _, e in ipairs(byGroup[g]) do
            local obs = d.events[e.name]
            add(""); add("### " .. e.name)
            add("")
            add("**" .. (STATUS[e.status] or e.status) .. "**" .. (e.internal and " · internal (no payload emitted)" or "")
                .. (used[e.name] and (" · used by " .. used[e.name] .. " achievements") or ""))
            add("")
            add(e.summary .. (e.when and ("  \nFires: " .. e.when) or ""))
            if e.derived then add(""); add("Derived from `" .. e.derived .. "` by the mod (no own game hook).") end
            if hooks[e.name] and #hooks[e.name] > 0 then
                add(""); add("Game functions: " .. table.concat((function()
                    local x = {}
                    for _, p in ipairs(hooks[e.name]) do
                        x[#x + 1] = classes[classOf(p)] and ("[" .. code(short(p)) .. "](functions/" .. classOf(p) .. ".md)") or code(short(p))
                    end
                    return x end)(), ", "))
            end
            if #e.fields > 0 then
                add(""); add("| Field | Type | Meaning | Seen values |"); add("|---|---|---|---|")
                for _, f in ipairs(e.fields) do
                    local of = obs and obs.fields[f[1]]
                    add(string.format("| `%s`%s | %s | %s | %s |", f[1], f.verified == false and " ?" or "", f[2], esc(f[3]),
                        of and esc(table.concat(of.values, ", ")) or "-"))
                end
            end
            if obs then add(""); add("Observed: " .. obs.n .. " times. " .. (next(obs.heists) and ("Where: " .. heistList(obs.heists, 8)) or "")) end
        end
    end
    -- events seen in data but not in the reference (extensions' own hooks)
    local extra = {}
    for name in pairs(d.events) do if not Events.get(name) then extra[#extra + 1] = name end end
    table.sort(extra)
    if #extra > 0 then
        add(""); add("## Other events seen (extensions)")
        for _, name in ipairs(extra) do
            local o = d.events[name]
            add(""); add("### " .. name); add(""); add("Observed " .. o.n .. " times. Fields: " .. table.concat(sorted(o.fields), ", "))
        end
    end
    return table.concat(L, "\n") .. "\n"
end

local function sampleLine(s)
    return (s.heist and ("[" .. heistName(s.heist) .. (s.t and (" t=" .. s.t .. "s") or "") .. "] ") or "") .. Collect.sampleText(s)
end

local function pageClass(cls, paths, d, eventOf)
    local L = {}
    local function add(s) L[#L + 1] = s end
    add("# " .. cls); add("")
    add("[Back to all classes](../functions.md)"); add("")
    for _, path in ipairs(paths) do
        local f = d.functions[path]
        local fn = path:match(":(.+)$")
        add("## " .. fn); add("")
        add(code(Collect.signatureText(path, f)) .. "  "); add("`" .. path .. "`"); add("")
        local src = table.concat(sorted(f.src), ", ")
        add(string.format("- Calls: %d (%s)%s", f.n, src, f.first and (" · first seen " .. f.first .. (f.last and (", last " .. f.last) or "")) or ""))
        if eventOf[path] then add("- Mod event: [" .. code(eventOf[path]) .. "](../events.md#" .. eventOf[path]:gsub("%.", "") .. ")") end
        if next(f.heists) then add("- Where: " .. heistList(f.heists, 10)) end
        if f.params == false then add("- Signature: not readable (reflection failed)") end
        if #f.samples > 0 then
            add("- Samples:")
            for i, s in ipairs(f.samples) do if i <= 6 then add("  - `" .. esc(sampleLine(s)):gsub("`", "'") .. "`") end end
        end
        add("")
    end
    return table.concat(L, "\n")
end

local function pageFunctions(d, write)
    local byClass, eventOf = {}, {}
    for event, paths in pairs(hookPaths()) do for _, p in ipairs(paths) do eventOf[p] = event end end
    for path in pairs(d.functions) do
        local c = classOf(path)
        byClass[c] = byClass[c] or {}
        table.insert(byClass[c], path)
    end
    local L = { "# Game functions", "",
        "Every game function seen firing in a play session (mod hooks, automatic catalogue, F3 trace), grouped by class, with its",
        "signature (from reflection), call count, where it fired and argument samples. Rare functions in one heist are the",
        "best candidates for heist-specific achievements and story-mission triggers: see [heists.md](heists.md).", "",
        "| Class | Functions | Calls |", "|---|---|---|" }
    for _, c in ipairs(sorted(byClass)) do
        table.sort(byClass[c])
        local calls = 0
        for _, p in ipairs(byClass[c]) do calls = calls + d.functions[p].n end
        L[#L + 1] = string.format("| [%s](functions/%s.md) | %d | %d |", c, c, #byClass[c], calls)
        write("functions/" .. c .. ".md", pageClass(c, byClass[c], d, eventOf))
    end
    if not next(byClass) then L[#L + 1] = "| (nothing collected yet) | | |" end
    return table.concat(L, "\n") .. "\n", byClass
end

local function pageHeists(d)
    local L = {}
    local function add(s) L[#L + 1] = s end
    add("# Heists"); add("")
    add("Per heist: map folders, loot bag types, interactions, functions that fired ONLY in this heist (story-mission and")
    add("special-achievement candidates) and the latest recorded mission timeline (first occurrence of everything, in order).")
    add("")
    local maps = d.values.map or {}
    for _, h in ipairs(Heists.HEISTS) do
        add("## " .. h.name); add("")
        add("- Id: `" .. h.id .. "`")
        local seen = {}
        for folder, v in pairs(maps) do if v.heist == h.id then seen[#seen + 1] = folder end end
        table.sort(seen)
        add("- Map folders (known): " .. table.concat(h.maps or {}, ", ") .. (#seen > 0 and (" · **seen: " .. table.concat(seen, ", ") .. "**") or " · not seen yet"))
        local bags = {}
        for _, v in pairs(d.values.bag or {}) do if v.heist == h.id then bags[#bags + 1] = code(v.bag) .. " ×" .. v.n end end
        table.sort(bags)
        if #bags > 0 then add("- Bag types: " .. table.concat(bags, ", ")) end
        local inter = {}
        for cls, v in pairs(d.values.interaction or {}) do if v.heist == h.id then inter[#inter + 1] = code(cls) .. " → " .. tostring(v.kind) end end
        table.sort(inter)
        if #inter > 0 then add("- Interactions: " .. table.concat(inter, ", ")) end
        local only = {}
        for path, f in pairs(d.functions) do
            local n, other = f.heists[h.id], false
            if n then for k in pairs(f.heists) do if k ~= h.id and k ~= "menu" then other = true end end end
            if n and not other then only[#only + 1] = path end
        end
        table.sort(only, function(a, b) return d.functions[a].n < d.functions[b].n end)
        if #only > 0 then
            add("- Only in this heist (" .. #only .. "):")
            for i, p in ipairs(only) do
                if i > 40 then add("  - … " .. (#only - 40) .. " more"); break end
                add("  - [" .. code(short(p)) .. "](functions/" .. classOf(p) .. ".md) ×" .. d.functions[p].n)
            end
        end
        local last
        for _, ms in ipairs(d.missions) do if ms.heist == h.id then last = ms end end
        if last then
            add(""); add("<details><summary>Timeline of the last recorded run (" .. (last.date or "?") .. ", " .. #last.timeline .. " entries)</summary>"); add("")
            for _, e in ipairs(last.timeline) do add(string.format("- %4ds %s", e.t or 0, e.what:match("^event ") and ("**" .. e.what .. "**") or code(short(e.what)))) end
            add(""); add("</details>")
        end
        add("")
    end
    local unknown = {}
    for folder, v in pairs(maps) do if v.heist == "?" then unknown[#unknown + 1] = folder end end
    table.sort(unknown)
    if #unknown > 0 then add("## Unknown map folders"); add(""); add(table.concat(unknown, ", ")); add("") end
    return table.concat(L, "\n")
end

local function pageLookups(d)
    local L = {}
    local function add(s) L[#L + 1] = s end
    add("# Lookups"); add("")
    add("Raw game names mapped to the ids the mod uses. Fix wrong ones in `game/hookdefs.lua` / `achievements/*.lua`.")
    add(""); add("## Difficulty index"); add(""); add("| Index | Read as | Seen on |"); add("|---|---|---|")
    for _, k in ipairs(sorted(d.values.difficulty or {})) do
        local v = d.values.difficulty[k]
        add(string.format("| %s | %s | %s |", k, tostring(v.assumed), heistName(v.heist)))
    end
    -- every player weapon class the mod knows (game/hookdefs.lua) + every class recorded, with the CURRENT mapping
    add(""); add("## Weapons"); add("")
    add("Every player weapon class (2026-12-14 class list) and its weapon. **seen** = used in a recorded heist, "
        .. "*guess* = mapped by elimination, not confirmed yet."); add("")
    add("| Class | Weapon | Type | Overkill | Status |"); add("|---|---|---|---|---|")
    local wname = {}
    for _, w in ipairs(Weapons.WEAPONS or {}) do wname[w.id] = w end
    local classes = {}
    for k in pairs(HookDefs.WEAPON_BY_CLASS or {}) do classes[k] = true end
    for k in pairs(d.values.weapon or {}) do classes[k] = true end
    for _, k in ipairs(sorted(classes)) do
        local id, _, ovk = HookDefs.weaponFromClass("BP_RangedWeapon_" .. k .. "_C")
        if not id then id, _, ovk = HookDefs.weaponFromClass("BP_MeleeWeapon_" .. k .. "_C") end
        local w = id and wname[id]
        local status = (d.values.weapon or {})[k] and "**seen**" or ((HookDefs.WEAPON_GUESS or {})[k] and "*guess*" or "mapped")
        add(string.format("| `%s` | %s | %s | %s | %s |", k, w and (w.name .. " (`" .. id .. "`)") or "**unmapped**",
            w and tostring(w.cat) or "", ovk and "yes" or "", status))
    end
    local missingW = {}
    local mapped = {}
    for _, id in pairs(HookDefs.WEAPON_BY_CLASS or {}) do mapped[id] = true end
    for _, w in ipairs(Weapons.WEAPONS or {}) do if not mapped[w.id] then missingW[#missingW + 1] = w.name end end
    if #missingW > 0 then add(""); add("No game class known yet: " .. table.concat(missingW, ", ") .. ".") end
    add(""); add("## Throwables"); add(""); add("| Class (DamageCauser) | Id | Status |"); add("|---|---|---|")
    local tcl = {}
    for k in pairs(HookDefs.THROWABLE_BY_CLASS or {}) do tcl[k] = true end
    for k in pairs(d.values.throwable or {}) do tcl[k] = true end
    for _, k in ipairs(sorted(tcl)) do
        local id = (HookDefs.THROWABLE_BY_CLASS or {})[k]
        local status = (d.values.throwable or {})[k] and "**seen**" or ((HookDefs.WEAPON_GUESS or {})[k] and "*guess*" or "mapped")
        add(string.format("| `%s` | %s | %s |", k, id and ("`" .. id .. "`") or "**unmapped**", status))
    end
    add(""); add("## Game stat codes (stat.incremented)"); add(""); add("| Code | Seen on | Count |"); add("|---|---|---|")
    for _, k in ipairs(sorted(d.values.stat or {})) do
        local v = d.values.stat[k]
        add(string.format("| `%s` | %s | %d |", k, heistName(v.heist), v.n or 0))
    end
    if not next(d.values.stat or {}) then
        add("| `zip-tie`, `mask-on`, `ammo-pickup`, `place-ecm`, `slide-distance` | (from catalogue samples of SBZPlayerState:Client_IncrementStat) | |")
    end
    add(""); add("## Interactions"); add(""); add("| Class | Kind | Seen on | Count |"); add("|---|---|---|---|")
    for _, k in ipairs(sorted(d.values.interaction or {})) do
        local v = d.values.interaction[k]
        add(string.format("| `%s` | %s | %s | %d |", k, tostring(v.kind), heistName(v.heist), v.n or 0))
    end
    add(""); add("## Loot bag types"); add(""); add("| Bag type | Heist | Count |"); add("|---|---|---|")
    for _, k in ipairs(sorted(d.values.bag or {})) do
        local v = d.values.bag[k]
        add(string.format("| `%s` | %s | %d |", tostring(v.bag), heistName(v.heist), v.n or 0))
    end
    add(""); add("## Characters that died"); add(""); add("| Class | Kind | Type | Seen on | Count |"); add("|---|---|---|---|---|")
    for _, k in ipairs(sorted(d.values.character or {})) do
        local v = d.values.character[k]
        local kind, etype = HookDefs.classify(k)   -- current rules (the recording may predate a fix)
        add(string.format("| `%s` | %s | %s | %s | %d |", k, tostring(kind or v.kind), tostring(etype or v.type), heistName(v.heist), v.n or 0))
    end
    add(""); add("## Doors"); add(""); add("| Class | Seen on | Count |"); add("|---|---|---|")
    for _, k in ipairs(sorted(d.values.door or {})) do
        local v = d.values.door[k]
        add(string.format("| `%s` | %s | %d |", k, heistName(v.heist), v.n or 0))
    end
    return table.concat(L, "\n") .. "\n"
end

local function pageIndex(d, byClass)
    local nf, nc = 0, 0
    for _ in pairs(d.functions) do nf = nf + 1 end
    for _ in pairs(byClass) do nc = nc + 1 end
    local ev, evSeen = 0, 0
    for _, e in ipairs(Events.list) do if not e.mod then ev = ev + 1; if d.events[e.name] or e.status == "verified" then evSeen = evSeen + 1 end end end
    local heistsSeen = {}
    for _, v in pairs(d.values.map or {}) do if v.heist and v.heist ~= "?" then heistsSeen[v.heist] = true end end
    local hs = 0; for _ in pairs(heistsSeen) do hs = hs + 1 end
    return table.concat({
        "# PAYDAY 3 modding wiki (generated)", "",
        "What the game does under the hood, collected from real play sessions with PD3Achievements: for this mod, for",
        "story-mission mods and for any other UE4SS mod. Generated by `python3 tools/build_wiki.py`; do not edit by hand.", "",
        "**Interactive version (searchable, loads your own data folder): open [index.html](index.html) in a browser.**", "",
        "| Page | What |", "|---|---|",
        "| [events.md](events.md) | The mod's events: meaning, payload fields, status, game functions behind them |",
        "| [functions.md](functions.md) | Every game function seen firing: signature, where, argument samples |",
        "| [heists.md](heists.md) | Per heist: map folders, bag types, interactions, heist-only functions, mission timeline |",
        "| [lookups.md](lookups.md) | Raw game names → mod ids: difficulty, weapons, interactions, bags, doors |",
        "| [reference.md](reference.md) | Facts from the fandom wiki (weapons + internal names, heists, loot values, enemies, challenges, skills) and the mod-vs-wiki check |", "",
        "## Coverage", "",
        string.format("- Data: %d install(s), %d session(s), %s to %s", d.meta.installs, d.meta.sessions, d.meta.first or "-", d.meta.last or "-"),
        string.format("- Game functions seen: %d in %d classes", nf, nc),
        string.format("- Game events seen or verified: %d / %d", evSeen, ev),
        string.format("- Heists seen: %d / %d", hs, #Heists.HEISTS),
        string.format("- Mission timelines: %d", #d.missions), "",
        "## Adding data", "",
        "1. Play with PD3Achievements installed. Everything is recorded automatically into `Mods/PD3Achievements/data/`.",
        "2. Copy that `data/` folder to `wiki/data/<name>/` (one folder per install; copying it again later is fine:",
        "   the `session_*.lua` files are used and add up without counting anything twice).",
        "3. Run `python3 tools/build_wiki.py`. Account ids, platform ids and e-mail addresses are redacted, but check the",
        "   samples for player names before committing.", "",
    }, "\n")
end

-- snapshots: list of decoded collected.lua tables. write(relPath, text).
function W.build(snapshots, write)
    local d = W.merge(snapshots)
    local fnPage, byClass = pageFunctions(d, write)
    write("events.md", pageEvents(d, byClass))
    write("functions.md", fnPage)
    write("heists.md", pageHeists(d))
    write("lookups.md", pageLookups(d))
    write("README.md", pageIndex(d, byClass))
    return d
end

function W.load(path) return Storage.load(path) end

return W
