-- Persists progress + tracked ids as a Lua table file next to the mod.
local Storage = {}

local KEYWORDS = {}
for w in ("and break do else elseif end false for function goto if in local nil not or repeat return then true until while"):gmatch("%a+") do KEYWORDS[w] = true end
local function key(k)
    if type(k) == "string" then
        return (k:match("^[%a_][%w_]*$") and not KEYWORDS[k]) and k or ("[" .. string.format("%q", k) .. "]")
    end
    return "[" .. tostring(k) .. "]"
end

-- pretty: sorted keys, one entry per line for the first levels (stable, diffable files); otherwise one compact line.
local function ser(v, pretty, depth)
    local t = type(v)
    if t == "number" then
        if v == math.floor(v) and v > -1e15 and v < 1e15 then return string.format("%d", v) end
        return string.format("%.17g", v)
    end
    if t == "boolean" then return tostring(v) end
    if t == "string" then return string.format("%q", v) end
    if t ~= "table" then return "nil" end
    depth = depth or 0
    local n, isList = #v, true
    for k in pairs(v) do if type(k) ~= "number" or k < 1 or k > n or k % 1 ~= 0 then isList = false; break end end
    local parts = {}
    if isList then
        for i = 1, n do parts[i] = ser(v[i], pretty, depth + 1) end
    else
        local keys = {}
        for k in pairs(v) do keys[#keys + 1] = k end
        if pretty then table.sort(keys, function(a, b)
            if type(a) == type(b) then return a < b end
            return type(a) == "number"
        end) end
        for _, k in ipairs(keys) do parts[#parts + 1] = key(k) .. (pretty and " = " or "=") .. ser(v[k], pretty, depth + 1) end
    end
    if #parts == 0 then return "{}" end
    if pretty and depth < 4 then
        local ind, ind2 = string.rep("  ", depth), string.rep("  ", depth + 1)
        return "{\n" .. ind2 .. table.concat(parts, ",\n" .. ind2) .. ",\n" .. ind .. "}"
    end
    return "{" .. table.concat(parts, pretty and ", " or ",") .. "}"
end

function Storage.encode(state, pretty) return "return " .. ser(state, pretty) end

function Storage.decode(text)
    local fn = load(text, "save", "t", {})  -- empty env: data only
    if not fn then return nil end
    local ok, res = pcall(fn)
    return ok and type(res) == "table" and res or nil
end

local function writeFile(path, text)
    local f, err = io.open(path, "w")
    if not f then return false, err end
    local ok, werr = f:write(text)
    f:close()
    if not ok then return false, werr end
    return true
end

-- Crash-safe save: the same content goes to "<name>.2.lua" first, then to "<name>.lua". A crash while writing one
-- of them always leaves the other one complete, and load() falls back to the copy. pretty: sorted + indented.
function Storage.copyPath(path) return (path:gsub("%.lua$", "")) .. ".2.lua" end
function Storage.save(path, state, pretty, header)
    local text = (header or "") .. Storage.encode(state, pretty) .. "\n"
    local ok2 = writeFile(Storage.copyPath(path), text)
    local ok, err = writeFile(path, text)
    return ok or ok2, err
end

local function loadOne(path)
    local f = io.open(path, "r")
    if not f then return nil, false end
    local text = f:read("a"); f:close()
    return Storage.decode(text), true
end
-- Loads "<name>.lua"; if it is missing or damaged (crash while saving), "<name>.2.lua".
function Storage.load(path)
    local data, existed = loadOne(path)
    if data then return data end
    local copy = loadOne(Storage.copyPath(path))
    if copy and existed then print("[PD3Ach] " .. path .. " was damaged: loaded the backup copy") end
    return copy
end

-- Plain one-file write (text files, logs).
Storage.writeFile = writeFile

return Storage
