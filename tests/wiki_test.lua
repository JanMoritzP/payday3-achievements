-- collected.lua round trip + wiki generation, with a fake engine (signature + heist context).
local Collect, Storage = require("game.collect"), require("core.storage")
local Events, HookDefs = require("game.events"), require("game.hookdefs")
local W = (require("wiki"))
local fails = 0
local function check(c, m) if not c then fails = fails + 1; print("FAIL: " .. m) end end

-- every event a hook emits is documented, and the reference is exportable
for _, def in ipairs(HookDefs.defs) do check(Events.get(def.event), "event documented: " .. def.event) end
local ex = Events.export()
check(ex["enemy.killed"] and #ex["enemy.killed"].fields >= 5 and ex["enemy.killed"].fields[1].name == "headshot", "export")

-- record a fake mission
local clock, heist = 1000, nil
Collect.reset()
Collect.now, Collect.today = function() return clock end, function() return "2026-12-10" end
Collect.context = function() if heist then return heist, "CookOff" end end
Collect.signature = function(path)
    if path:find("Multicast_SecureBag") then return { { name = "Bag", type = "Object<SBZBag>" }, { name = "Amount", type = "Int" } } end
end
local P = "/Script/Starbreeze.SBZBagManager:Multicast_SecureBag"
Collect.call(P, "catalog", { "MGR", "BAG", 1 }, 3)
check(Collect.fn(P).heists.menu == 1 and #Collect.data.missions == 0, "menu call, no mission")
heist = "cook_off"; clock = clock + 10
Collect.call(P, "catalog", { "MGR", "BAG", 2 }, 3)
clock = clock + 7
Collect.call("/Script/Starbreeze.SBZFoo:Multicast_Bar", "hook", { "X" }, 1)
Collect.event("loot.secured", { bag = "BurntMeth", value = 0, heist = "cook_off" })
Collect.event("loot.secured", { bag = "BurntMeth", value = 0, heist = "cook_off" })
Collect.value("map", "CookOff", { heist = "cook_off" })
Collect.value("bag", "cook_off/BurntMeth", { heist = "cook_off", bag = "BurntMeth" })
local f = Collect.fn(P)
check(f.n == 2 and f.heists.cook_off == 1 and f.src.catalog, "counts per heist")
check(f.samples[2].args.Bag == '"BAG"' and f.samples[2].args.Amount == "2", "args named from signature")
check(Collect.signatureText(P) == "Multicast_SecureBag(Object<SBZBag> Bag, Int Amount)", Collect.signatureText(P))
local tl = Collect.data.missions[1].timeline
check(#Collect.data.missions == 1 and #tl == 3 and tl[1].what == P and tl[2].t == 7 and tl[3].what == "event loot.secured", "timeline")
check(#Collect.data.events["loot.secured"].fields.bag.values == 1, "distinct values")
check(Collect.redact("id 0123456789abcdef0123456789abcdef and 76561198000000000 a@b.com") == "id <id> and <id> <email>", "redaction")

-- pretty file round trip + old format migration
local text = Storage.encode(Collect.data, true)
local back = Storage.decode(text)
check(back and back.functions[P].samples[2].args.Amount == "2" and text:find("\n  functions = {", 1, true), "pretty round trip")
local old = { args = { [P] = { n = 4, samples = { "self=x" } } }, catalog = { [P] = { n = 9, sample = "s" } },
              fields = { ["enemy.killed"] = { headshot = { n = 3, sample = "true" } } }, values = { map = { X = { heist = "?" } } } }
local m = Collect.migrate(old)
check(m.functions[P].n == 9 and m.functions[P].src.hook and m.functions[P].src.catalog and m.events["enemy.killed"].fields.headshot.values[1] == "true"
    and m.values.map.X, "migration v1 -> v2")

-- wiki
local pages = {}
local d = W.build({ back, back }, function(rel, t) pages[rel] = t end)
check(d.functions[P].n == 4 and d.meta.installs == 2, "merge sums installs")
check(pages["README.md"] and pages["events.md"] and pages["heists.md"] and pages["lookups.md"] and pages["functions/SBZBagManager.md"], "pages written")
check(pages["functions/SBZBagManager.md"]:find("Multicast_SecureBag(Object<SBZBag> Bag, Int Amount)", 1, true), "signature on class page")
check(pages["heists.md"]:find("seen: CookOff", 1, true) and pages["heists.md"]:find("Only in this heist", 1, true), "heist page")
check(pages["events.md"]:find("BurntMeth", 1, true), "observed values on events page")

Collect.reset()
Collect.now, Collect.today = function() return os.time() end, function() return os.date("%Y-%m-%d") end
Collect.context, Collect.signature = function() end, function() end
print(fails == 0 and "wiki tests passed" or (fails .. " wiki failures"))
return fails == 0
