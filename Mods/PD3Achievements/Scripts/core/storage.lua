-- Persists progress + tracked ids as a Lua table file next to the mod.
local Storage = {}

local function ser(v, indent)
    local t = type(v)
    if t == "number" or t == "boolean" then return tostring(v) end
    if t == "string" then return string.format("%q", v) end
    if t == "table" then
        local parts = {}
        for k, val in pairs(v) do
            local key = type(k) == "string" and ("[" .. string.format("%q", k) .. "]") or ("[" .. k .. "]")
            parts[#parts + 1] = key .. "=" .. ser(val)
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return "nil"
end

function Storage.encode(state) return "return " .. ser(state) end

function Storage.decode(text)
    local fn = load(text, "save", "t", {})  -- empty env: data only
    if not fn then return nil end
    local ok, res = pcall(fn)
    return ok and type(res) == "table" and res or nil
end

function Storage.save(path, state)
    local f, err = io.open(path, "w")
    if not f then return false, err end
    f:write(Storage.encode(state)); f:close()
    return true
end

function Storage.load(path)
    local f = io.open(path, "r")
    if not f then return nil end
    local text = f:read("a"); f:close()
    return Storage.decode(text)
end

return Storage
