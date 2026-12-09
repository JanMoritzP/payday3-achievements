-- Optional cross-mod event channel built on UE4SS shared variables (UNVERIFIED in-game; the store is injected).
-- A mod running in its OWN Lua state sends events with sdk/PD3AchClient.lua; we poll and emit them.
-- Per-mod slots avoid races: only the sender writes "<key>.w" and ".m<n>", only we read them.
-- Wire format of one message:  name \t k=t:v ; k=t:v   (t = n number, b boolean, s string; v percent-encoded)
local Mailbox = { _read = {} }

local function enc(s) return (tostring(s):gsub("[%%;=\t\n\r]", function(c) return string.format("%%%02X", c:byte()) end)) end
local function dec(s) return (s:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)) end

function Mailbox.decode(msg)
    local name, rest = msg:match("^([^\t]+)\t?(.*)$")
    if not name then return nil end
    local payload = {}
    for pair in rest:gmatch("[^;]+") do
        local k, t, v = pair:match("^([^=]+)=(%a):(.*)$")
        if k then
            v = dec(v)
            if t == "n" then v = tonumber(v) elseif t == "b" then v = (v == "true") end
            payload[dec(k)] = v
        end
    end
    return dec(name), payload
end

Mailbox.encode_for_tests = function(name, payload) -- mirrors sdk/PD3AchClient.lua
    local parts = {}
    for k, v in pairs(payload or {}) do
        local t = type(v) == "number" and "n" or type(v) == "boolean" and "b" or "s"
        parts[#parts + 1] = enc(k) .. "=" .. t .. ":" .. enc(v)
    end
    return enc(name) .. "\t" .. table.concat(parts, ";")
end

-- Poll every registered modid. get(key) -> value|nil. onEvent(modid, name, payload).
function Mailbox.poll(modids, get, onEvent)
    for _, modid in ipairs(modids) do
        local base = "PD3Ach.mb." .. modid
        local w = tonumber(get(base .. ".w")) or 0
        local r = Mailbox._read[modid] or 0
        for i = r + 1, math.min(w, r + 200) do      -- cap per poll so a spammer can't stall the game thread
            local msg = get(base .. ".m" .. i)
            if type(msg) == "string" then
                local name, payload = Mailbox.decode(msg)
                if name then onEvent(modid, name, payload) end
            end
            Mailbox._read[modid] = i
        end
    end
end

function Mailbox.reset() Mailbox._read = {} end
return Mailbox
