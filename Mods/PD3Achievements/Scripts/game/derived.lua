-- Events derived from other events in pure Lua (no game hooks needed).
-- kill.streak: consecutive kills with < WINDOW seconds between them.
local Events = require("core.events")
local Derived = { WINDOW = 5, _streak = 0, _last = nil }

function Derived.start(now)
    now = now or os.clock
    Events.on("enemy.killed", function()
        local t = now()
        if Derived._last and t - Derived._last <= Derived.WINDOW then Derived._streak = Derived._streak + 1
        else Derived._streak = 1 end
        Derived._last = t
        Events.emit("kill.streak", { streak = Derived._streak })
    end)
end

function Derived.reset() Derived._streak, Derived._last = 0, nil end
return Derived
