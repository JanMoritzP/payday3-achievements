-- Events derived from other events in pure Lua (no game hooks needed).
-- kill.streak: consecutive kills with < WINDOW seconds between them.
-- kill.multi:  kills within MULTI seconds of game time (payload.time) of each other: double kills, one grenade.
local Events = require("core.events")
local Derived = { WINDOW = 5, MULTI = 0.25, _streak = 0, _last = nil, _multi = 0, _multiT = nil, _multiExpl = true }

function Derived.start(now)
    now = now or os.clock
    Events.on("enemy.killed", function()
        local t = now()
        if Derived._last and t - Derived._last <= Derived.WINDOW then Derived._streak = Derived._streak + 1
        else Derived._streak = 1 end
        Derived._last = t
        Events.emit("kill.streak", { streak = Derived._streak })
    end)
    Events.on("enemy.killed", function(p)
        local t = type(p) == "table" and type(p.time) == "number" and p.time or now()
        if Derived._multiT and t - Derived._multiT <= Derived.MULTI and t >= Derived._multiT then
            Derived._multi = Derived._multi + 1
            Derived._multiExpl = Derived._multiExpl and p.explosive == true
        else
            Derived._multi, Derived._multiExpl = 1, p.explosive == true
        end
        Derived._multiT = t
        if Derived._multi >= 2 then Events.emit("kill.multi", { count = Derived._multi, explosive = Derived._multiExpl }) end
    end)
end

function Derived.reset() Derived._streak, Derived._last, Derived._multi, Derived._multiT = 0, nil, 0, nil end
return Derived
