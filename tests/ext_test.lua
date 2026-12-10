local Core = require("core")
local E, P, T, R, X = Core.Events, Core.Progress, Core.Tracker, Core.Registry, Core.Extensions
local Mailbox = require("core.mailbox")
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end
X._log = function() end
local function fresh()
    E.reset(); P.reset(); T.reset(); R.reset(); X.reset()
    Core.init{ definitions = { (require("achievements.loot")), (require("achievements.heists")) } }
end

fresh()
local core_n = #R.list()
-- 1. data-only extension, where-filter, amountFrom, namespacing, chain onto core + own
local ok, err = X.register{ modid = "demo", name = "Demo", achievements = {
    { id = "a", name = "A", goal = 2, event = "demo.boss", where = { boss = "foo", tier = { 1, 2 } } },
    { id = "b", name = "B", goal = 5, event = "demo.boss", requires = { "a", "heists_1" } },
    { id = "sum", name = "S", goal = 100, event = "demo.dmg", amountFrom = "amount" } } }
check(ok, "register ok: " .. tostring(err))
check(#R.list() == core_n + 3 and R.get("demo/a") and R.get("demo/b").requires[1] == "demo/a", "namespaced + refs resolved")
check(R.get("demo/b").requires[2] == "heists_1", "core ref stays core")
E.emit("demo.boss", { boss = "bar", tier = 1 }); check(P.get("demo/a") == 0, "where mismatch ignored")
E.emit("demo.boss", { boss = "foo", tier = 2 }); E.emit("demo.boss", { boss = "foo", tier = 1 })
check(P.status("demo/a") == "completed", "where list match completes")
check(P.status("demo/b") == "locked", "chain waits for core prerequisite")
E.emit("demo.dmg", { amount = 60 }); E.emit("demo.dmg", { amount = 40 })
check(P.status("demo/sum") == "completed", "amountFrom")
-- 2. isolation: bad extensions are rejected and rolled back, core untouched
local n = #R.list()
check(not X.register{ modid = "demo", achievements = {} }, "duplicate modid rejected")
check(not X.register{ modid = "bad1", achievements = { { id = "x", goal = 1, event = "e", requires = { "nope" } } } }, "unknown ref rejected")
check(not X.register{ modid = "bad3", achievements = { { id = "x", goal = 0, event = "e" } } }, "invalid def rejected")
check(not X.register{ modid = "bad4", achievements = {}, setup = function() error("boom") end }, "throwing setup rejected")
check(not X.register{ modid = "bad5", api = 99 }, "future api rejected")
check(not X.register{ modid = "bad 6" }, "bad modid rejected")
check(#R.list() == n and R.get("bad1/x") == nil, "rollback leaves registry intact")
-- 3. emit restrictions + setup code
local gotEvt
check(X.register{ modid = "code", achievements = { { id = "c", goal = 1, event = "code.ping" } },
    setup = function(api)
        api.on("code.ping", function() gotEvt = true end)
        local ok2 = pcall(api.emit, "enemy.killed", {}); check(not ok2, "cannot fake core events")
        local ok3 = pcall(api.emit, "achievement.completed", { id = "kills_1" }); check(not ok3, "cannot fake completions")
    end }, "setup extension loads")
E.emit("code.ping", {})
check(gotEvt and P.status("code/c") == "completed", "emit own namespaced event works")
-- 4. late load restores tracked ids saved earlier
fresh(); X.reset()
T.import({ "late/z" }); check(#T.list() == 0 and T.export()[1] == "late/z", "unknown tracked id kept pending")
X.register{ modid = "late", achievements = { { id = "z", goal = 3, event = "late.e" } } }
check(T.isTracked("late/z"), "restored on late registration")
-- 5. progress survives mod removal / reinstall
P.import({ ["late/z"] = { value = 2, completed = false } })
fresh(); P.import({ ["late/z"] = { value = 2, completed = false } })
X.register{ modid = "late", achievements = { { id = "z", goal = 3, event = "late.e" } } }
check(P.get("late/z") == 2, "saved progress picked up when extension loads")
-- 6. file loading + scanning with a fake lister
local tmp = os.tmpname(); os.remove(tmp); local dir = tmp .. "_d/"
os.execute("mkdir -p '" .. dir .. "Mods/Other' '" .. dir .. "Mods/PD3Achievements/extensions'")
local function write(path, text) local f = io.open(path, "w"); f:write(text); f:close() end
write(dir .. "Mods/Other/pd3ach_extension.lua", 'return { modid = "other", achievements = { { id = "q", goal = 1, event = "other.e" } } }')
write(dir .. "Mods/PD3Achievements/extensions/loc.lua", 'return { modid = "loc", achievements = { { id = "w", goal = 1, event = "loc.e" } } }')
write(dir .. "Mods/PD3Achievements/extensions/broken.lua", "return {{{")
fresh()
local function lister(d)
    if d:find("extensions") then return { "loc.lua", "broken.lua", "readme.txt" } end
    return { "PD3Achievements", "Other", "NoExt" }
end
X.scan(dir .. "Mods/PD3Achievements/", dir .. "Mods/", "PD3Achievements", lister)
check(R.get("other/q") and R.get("loc/w"), "scan loads sibling-mod and local extensions")
check(X.loaded.broken == nil and not R.get("broken/x"), "broken file skipped")
local before = #R.list(); X.scan(dir .. "Mods/PD3Achievements/", dir .. "Mods/", "PD3Achievements", lister)
check(#R.list() == before, "rescan is idempotent")
os.execute("rm -rf '" .. dir .. "'")
-- 7. mailbox: other mod's state -> events (client code is a separate, self-contained copy)
fresh(); X.register{ modid = "mb", achievements = { { id = "m", goal = 3, event = "mb.hit", where = { kind = "x y;z" }, amountFrom = "n" } } }
local store = {}
local Client = dofile(ROOT .. "/sdk/PD3AchClient.lua")
local c = Client.new("mb", function(k, v) store[k] = v end)
c.emit("mb.hit", { kind = "x y;z", n = 2 }); c.emit("mb.hit", { kind = "x y;z", n = 1, flag = true })
check(not pcall(c.emit, "enemy.killed", {}), "client refuses foreign event names")
X.pollMailbox(function(k) return store[k] end)
check(P.status("mb/m") == "completed", "events cross via mailbox with special characters + numbers intact")
X.pollMailbox(function(k) return store[k] end)
check(P.get("mb/m") == 3, "messages are not replayed")
store["PD3Ach.mb.mb.m3"] = Mailbox.encode_for_tests("enemy.killed", {}); store["PD3Ach.mb.mb.w"] = 3
local killed = 0; E.on("enemy.killed", function() killed = killed + 1 end)
X.pollMailbox(function(k) return store[k] end)
check(killed == 0, "mailbox cannot inject core events")
-- story-mission style extension: event reference + hooks through the core resolver
local hooked = {}
X.game = { events = function() return { ["enemy.killed"] = { fields = {} } } end, hook = function(def) hooked[#hooked + 1] = def end }
local refSeen, badHook
ok, err = X.register{ modid = "story", setup = function(api)
    refSeen = api.events()["enemy.killed"] ~= nil
    api.hook{ event = "story.vault_opened", candidates = { { path = "/Script/Starbreeze.SBZVault:Multicast_Open", extract = function() return {} end } } }
    badHook = pcall(api.hook, { event = "enemy.killed", candidates = {} })
end }
check(ok and refSeen and #hooked == 1 and hooked[1].event == "story.vault_opened", "api.events / api.hook: " .. tostring(err))
check(not badHook, "extension cannot hook core event names")
X.game = nil

-- custom texts (texts.lua from tools/text_editor.html) apply to core and extension achievements
R.setTexts({ ["kills_1"] = { name = "Renamed" }, ["textmod/a"] = { description = "New desc", name = "" } })
local okT = X.register{ modid = "textmod", achievements = { { id = "a", name = "A", description = "old", goal = 1, event = "textmod.x" } } }
check(okT and R.get("textmod/a").description == "New desc" and R.get("textmod/a").name == "A" and R.get("textmod/a").defaultDescription == "old",
    "texts override extension achievement (empty name keeps default)")
R.setTexts({})
print(fails == 0 and "extension tests passed" or (fails .. " extension failures"))
return fails == 0
