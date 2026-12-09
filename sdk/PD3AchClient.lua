-- PD3Achievements client for OTHER mods (copy this file next to your mod's main.lua and `require` it).
-- Sends events to PD3Achievements from your own Lua state so its achievements can progress:
--
--   local Ach = require("PD3AchClient").new("mymod")      -- same modid as in your pd3ach_extension.lua
--   Ach.emit("mymod.boss_killed", { boss = "foo", amount = 1 })
--
-- Event names MUST start with "<modid>." (others are dropped). Payload values: numbers, booleans, strings.
-- Uses UE4SS shared variables (SetSharedVariable). UNVERIFIED in-game: if your UE4SS build exposes it only
-- as ModRef:SetSharedVariable, this falls back to that automatically.
local Client = {}

local function enc(s) return (tostring(s):gsub("[%%;=\t\n\r]", function(c) return string.format("%%%02X", c:byte()) end)) end

function Client.new(modid, setVar)
    assert(type(modid) == "string" and modid:match("^[%w_%-]+$"), "invalid modid")
    setVar = setVar or SetSharedVariable or (ModRef and function(k, v) return ModRef:SetSharedVariable(k, v) end)
    assert(setVar, "no shared-variable API available")
    local base, n, self = "PD3Ach.mb." .. modid, 0, {}
    function self.emit(name, payload)
        assert(name:sub(1, #modid + 1) == modid .. ".", "event must be named '" .. modid .. ".*'")
        local parts = {}
        for k, v in pairs(payload or {}) do
            local t = type(v) == "number" and "n" or type(v) == "boolean" and "b" or "s"
            parts[#parts + 1] = enc(k) .. "=" .. t .. ":" .. enc(v)
        end
        n = n + 1
        setVar(base .. ".m" .. n, enc(name) .. "\t" .. table.concat(parts, ";"))
        setVar(base .. ".w", n)       -- written last: the reader only sees complete messages
    end
    return self
end

return Client
