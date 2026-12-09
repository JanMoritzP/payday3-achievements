-- Thin wrapper over UE4SS globals so the hook layer can be unit-tested with a fake.
-- Everything here touches the live engine API and is UNVERIFIED in-game; each call is pcall'd by callers.
local UE = {}

function UE.log(msg) print("[PD3Ach] " .. tostring(msg)) end

-- UE4SS requires the first callback ("No overload found for function 'RegisterHook'" when it is nil, seen in-game),
-- so post-only hooks get a no-op pre callback.
local function noop() end
function UE.registerHook(path, pre, post)
    if post then return RegisterHook(path, pre or noop, post) end
    return RegisterHook(path, pre or noop)
end  -- returns preId, postId
function UE.unregisterHook(path, preId, postId) return UnregisterHook(path, preId, postId) end

-- Calls fn(fullName, object) for every UObject. fullName like "Function /Script/Mod.Class:Func".
function UE.forEachObject(fn)
    ForEachUObject(function(obj)
        local ok, name = pcall(function() return obj:GetFullName() end)
        if ok and name then fn(name, obj) end
    end)
end

-- Calls fn(fullName) for each UFunction of a UClass object.
function UE.forEachFunction(classObj, fn)
    classObj:ForEachFunction(function(f)
        local ok, name = pcall(function() return f:GetFullName() end)
        if ok and name then fn(name) end
    end)
end

-- UE4SS passes hook params as RemoteUnrealParam; :get() unwraps. Plain values pass through.
function UE.unwrap(p)
    if type(p) == "table" or type(p) == "userdata" then
        local ok, v = pcall(function() return p:get() end)
        if ok then return v end
    end
    return p
end

function UE.writeFile(path, text)
    local f = io.open(path, "w"); if not f then return false end
    f:write(text); f:close(); return true
end

function UE.now() return os.clock() end

return UE
