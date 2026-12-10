-- Loot & money. Events: loot.secured{ value }, bag.secured{}
local Lib = require("achievements.lib")
return function(R)
    Lib.ladder(R, { prefix = "cash", format = "money", category = "Loot", event = "loot.secured", title = "Cash",
        thresholds = { 100000, 500000, 1000000, 5000000, 10000000, 50000000, 100000000 },
        names = { "Pocket Change", "Comfortable", "Millionaire", "Tycoon", "Magnate", "Scrooge", "Dragon's Hoard" },
        amount = function(p) return p.value or 0 end,
        describe = function(g) return "Secure $" .. Lib.fmt(g) .. " in loot." end })
    Lib.ladder(R, { prefix = "bags", unit = "bags", category = "Loot", event = "bag.secured", title = "Bagman",
        thresholds = { 10, 50, 100, 250, 500, 1000 },
        names = { "Carrier", "Hauler", "Mule", "Pack Animal", "Moving Company", "Freight Train" },
        describe = function(g) return "Secure " .. Lib.fmt(g) .. " bags." end })
end
