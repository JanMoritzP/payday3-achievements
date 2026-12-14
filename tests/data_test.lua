-- Automatic collection: crash-safe files, session vs merged store, catalogue crash quarantine, GT.later.
local Storage, Collect, Catalog, GT = require("core.storage"), require("game.collect"), require("game.catalog"), require("game.gamethread")
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end
local tmp = os.tmpname()
local made = {}
local function path(n) local p = tmp .. "_" .. n; made[#made + 1] = p; made[#made + 1] = Storage.copyPath(p); return p end
local function read(p) local f = io.open(p, "r"); if not f then return nil end local t = f:read("*a"); f:close(); return t end

-- storage: two copies; a damaged main file falls back to the copy
local sp = path("store.lua")
check(Storage.save(sp, { a = 1, b = { "x" } }, true), "save")
check(read(Storage.copyPath(sp)) == read(sp), "copy written")
Storage.writeFile(sp, "return { a = ")   -- torn write
local t = Storage.load(sp)
check(t and t.a == 1 and t.b[1] == "x", "damaged file -> backup copy")
os.remove(sp); os.remove(Storage.copyPath(sp))
check(Storage.load(sp) == nil, "nothing saved -> nil")

-- collect: the session store counts only this session, the merged one everything
local cp, sp1, sp2 = path("collected.lua"), path("session_1.lua"), path("session_2.lua")
local clock, heist = 0, nil
Collect.now, Collect.today = function() return clock end, function() return "2026-12-14" end
Collect.context = function() if heist then return heist, "Map" end end
Collect.signature = function() end
local P = "/Script/Starbreeze.SBZX:Multicast_Y"
local newMissions = {}
Collect.onNewMission = function(h) newMissions[#newMissions + 1] = h end
Collect.init(cp, sp1)
heist = "cook_off"
Collect.call(P, "catalog", { "S", 1 }, 2); Collect.call(P, "catalog", { "S", 2 }, 2)
Collect.event("loot.secured", { bag = "Meth" })
check(Collect.session.missions[1] == Collect.data.missions[1], "mission shared by both stores")
check(#newMissions == 1 and newMissions[1] == "cook_off", "onNewMission")
Collect.saveAll()
Collect.onNewMission = nil
clock, heist = 100, nil
Collect.init(cp, sp2)   -- next game session
heist = "dirty_ice"; clock = 200
Collect.call(P, "catalog", { "S", 3 }, 2)
check(Collect.sessionCount(P) == 1 and Collect.fn(P).n == 3, "session count vs merged count")
Collect.saveAll()
local s1, s2, all = Storage.load(sp1), Storage.load(sp2), Storage.load(cp)
check(s1.functions[P].n == 2 and s2.functions[P].n == 1 and all.functions[P].n == 3, "files: 2 + 1 = 3")
check(s1.meta.kind == "session" and all.meta.kind == "cumulative" and all.meta.sessions == 2, "meta")
check(#all.missions == 2 and #s2.missions == 1 and s2.missions[1].heist == "dirty_ice", "missions per file")
-- the wiki adds session files up to the same numbers as the merged file
local W = (require("wiki"))
local m = W.merge({ s1, s2 })
check(m.functions[P].n == 3 and #m.missions == 2, "wiki merge of session files")
Collect.reset()

check(Collect.isHeist("cook_off") and Collect.isHeist("map:NewDlcBank") and not Collect.isHeist("map:MainMenu_P")
    and not Collect.isHeist(nil) and not Collect.isHeist("map:Lobby"), "isHeist")
-- one file per heist: opened when a heist is detected, closed on leaving; only that heist inside
do
    local hp, hp2 = path("heist_a.lua"), path("heist_b.lua")
    local files, ended = { cook_off = hp, dirty_ice = hp2 }, {}
    Collect.reset()
    Collect.init(nil, nil)
    Collect.heistPath = function(h) return files[h] end
    Collect.onHeistEnded = function(m) ended[#ended + 1] = m end
    heist, clock = nil, 1000
    Collect.call(P, "catalog", { "S", 0 }, 2)
    check(Collect.heist == nil and not Collect.inHeist(), "menu: no heist file")
    heist, clock = "cook_off", 1010
    Collect.call(P, "catalog", { "S", 1 }, 2)
    check(Collect.inHeist() and Collect.heistFile == hp, "heist detected: file opened")
    Collect.heistCompleted({ heist = "cook_off", stealth = true })
    clock = 1100
    Collect.call(P, "catalog", { "S", 2 }, 2)
    Collect.endHeist("level load")
    local h = Storage.load(hp)
    check(h and h.meta.kind == "heist" and h.meta.result == "completed" and h.meta.duration == 90 and h.meta.completed.stealth == "true",
        "heist file meta")
    check(h.functions[P].n == 2 and #h.missions == 1 and Collect.fn(P).n == 3, "heist file has only that heist")
    check(#ended == 1 and Collect.heist == nil, "closed")
    -- next heist without a level load in between: the old one is closed as "left", the new one opened
    heist, clock = "dirty_ice", 1200
    Collect.call(P, "catalog", { "S", 3 }, 2)
    heist, clock = "cook_off", 1300
    files.cook_off = path("heist_c.lua")
    Collect.call(P, "catalog", { "S", 4 }, 2)
    local h2 = Storage.load(hp2)
    check(h2 and h2.meta.result == "left" and h2.functions[P].n == 1 and Collect.heistFile == files.cook_off, "switch heists")
    Collect.endHeist("level load")
    Collect.heistPath, Collect.onHeistEnded = nil, nil
    Collect.reset()
end

-- catalogue: crash quarantine
local fake = { hooks = {}, objs = {} }
for i = 1, 45 do fake.objs[#fake.objs + 1] = string.format("Function /Script/Starbreeze.SBZA:Multicast_F%02d", i) end
fake.objs[#fake.objs + 1] = "Function /Script/Starbreeze.SBZA:Multicast_PlayAnimFoo"   -- excluded (Anim)
fake.objs[#fake.objs + 1] = "Function /Script/Engine.Actor:Multicast_X"                -- not the game module
fake.objs[#fake.objs + 1] = "BlueprintGeneratedClass /Game/Heists/BP_Mason.BP_Mason_C"
fake.objs[#fake.objs + 1] = "Class /Script/Starbreeze.SBZA"
function fake.forEachObject(fn) for _, o in ipairs(fake.objs) do fn(o) end end
function fake.registerHook(p, cb) if fake.boom == p then error("boom") end fake.hooks[p] = cb; return 1, 2 end
function fake.unwrap(v) return v end
local st = path("state.lua")
local fl = path("functions.txt")
Catalog.init(st)
check(Catalog.plan(fake, fl) == 45 and #Catalog.queue == 2, "plan: 45 functions in 2 batches")
check(read(fl):find("Multicast_F45", 1, true) and read(fl):find("PlayAnimFoo", 1, true), "function list has every game function")
-- simulate a crash in the middle of installing batch 1: state says "installing"
local s = Storage.load(st)
s.installing = Catalog.queue[1]
Storage.save(st, s, true)
Catalog.init(st)   -- next start
check(Catalog.state.suspects["/Script/Starbreeze.SBZA:Multicast_F01"] and Catalog.state.crashStreak == 1, "batch -> suspects")
Catalog.plan(fake)
check(#Catalog.queue == 1 + 40 and #Catalog.queue[#Catalog.queue] == 1, "suspects hooked one by one, last")
-- crash again on a single suspect -> banned
s = Storage.load(st); s.installing = { "/Script/Starbreeze.SBZA:Multicast_F07" }; Storage.save(st, s, true)
Catalog.init(st)
check(Catalog.state.banned["/Script/Starbreeze.SBZA:Multicast_F07"] and not Catalog.state.suspects["/Script/Starbreeze.SBZA:Multicast_F07"], "single -> banned")
check(Catalog.plan(fake) == 44, "banned function is skipped")
-- install everything
Collect.init(nil, nil)
Catalog.running = true
local steps = 0
while not Catalog.step(fake) do steps = steps + 1 end
check(Catalog.hooked == 44 and Catalog.state.crashStreak == 0 and Storage.load(st).installing == nil, "installed, streak reset")
-- the callback records into Collect only inside a heist; a paused catalogue records nothing
heist = nil
fake.hooks["/Script/Starbreeze.SBZA:Multicast_F02"]("SELF", 4)
check(Collect.fn("/Script/Starbreeze.SBZA:Multicast_F02") == nil, "menu: catalogue records nothing")
heist, clock = "dirty_ice", clock + 100
fake.hooks["/Script/Starbreeze.SBZA:Multicast_F02"]("SELF", 5)
check(Collect.fn("/Script/Starbreeze.SBZA:Multicast_F02").n == 1, "callback records")
Catalog.toggle()
fake.hooks["/Script/Starbreeze.SBZA:Multicast_F02"]("SELF", 6)
check(Collect.fn("/Script/Starbreeze.SBZA:Multicast_F02").n == 1 and not Catalog.running, "paused: nothing recorded")
Catalog.toggle()
-- chatty functions are ignored and remembered
Catalog.SPAM = 3
for i = 1, 5 do fake.hooks["/Script/Starbreeze.SBZA:Multicast_F03"]("SELF", i) end
check(Collect.sessionCount("/Script/Starbreeze.SBZA:Multicast_F03") == 4, "stops recording past SPAM")
for _ = 1, 30 do Catalog.step(fake) end
check(Storage.load(st).spam["/Script/Starbreeze.SBZA:Multicast_F03"], "spam remembered")
Catalog.SPAM = 3000
-- three crashed starts in a row -> automatic recording off
for _ = 1, 3 do s = Storage.load(st); s.installing = { "a", "b" }; Storage.save(st, s, true); Catalog.init(st) end
check(not Catalog.autoEnabled() and not Catalog.start(fake, function() end, function() end), "auto off after 3 crashes")
local planned = false
Catalog.start(fake, function() planned = true end, function() end)
check(Catalog.toggle() and planned and Catalog.running, "F10 starts it by hand when auto is off")
-- class list once per heist
local cl = path("classes.txt")
s = Storage.load(st); s.auto = nil; s.crashStreak = 0; Storage.save(st, s, true); Catalog.init(st)
check(Catalog.scanClasses(fake, "touch_the_sky", cl) and read(cl):find("BP_Mason", 1, true), "class list")
check(not Catalog.scanClasses(fake, "touch_the_sky", cl), "class list only once per heist")
Collect.reset()
Catalog.running, Catalog.state = false, nil

-- GT.later runs once, after the every-functions
local order = {}
GT._fns, GT._once, GT.paused, GT.resumeAt, GT._last = {}, {}, false, 0, -1e9
GT.every(function() order[#order + 1] = "every" end)
GT.later(function() order[#order + 1] = "once" end)
GT.pump(); GT._last = -1e9; GT.pump()
check(table.concat(order, ",") == "every,once,every", "GT.later: " .. table.concat(order, ","))
GT._fns = {}

for _, p in ipairs(made) do os.remove(p) end
os.remove(tmp)
if fails == 0 then print("data tests passed") end
return fails == 0
