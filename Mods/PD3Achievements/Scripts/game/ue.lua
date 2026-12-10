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

-- Parameter list of a UFunction via reflection: { {name, type, ret?, out?}, ... } or nil. UNVERIFIED in-game
-- (UE4SS UStruct:ForEachProperty); every step is pcall'd, a failure only means "signature unknown".
local CPF_OutParm, CPF_ReturnParm = 0x100, 0x400
local function fname(o) local ok, n = pcall(function() return o:GetFName():ToString() end); return ok and n or nil end
function UE.signature(path)
    local ok, fn = pcall(StaticFindObject, path)
    if not ok or not fn then return nil end
    local okV, valid = pcall(function() return fn:IsValid() end)
    if not (okV and valid) then return nil end
    local params = {}
    local okE = pcall(function()
        fn:ForEachProperty(function(prop)
            local p = { name = fname(prop) or "?" }
            local okC, cls = pcall(function() return prop:GetClass():GetFName():ToString() end)
            p.type = okC and tostring(cls):gsub("Property$", "") or "?"
            local inner
            if p.type == "Object" or p.type == "WeakObject" or p.type == "SoftObject" or p.type == "Class" then
                local okI, c = pcall(function() return prop:GetPropertyClass() end); inner = okI and c and fname(c)
            elseif p.type == "Struct" then
                local okI, st = pcall(function() return prop:GetStruct() end); inner = okI and st and fname(st)
            elseif p.type == "Enum" or p.type == "Byte" then
                local okI, en = pcall(function() return prop:GetEnum() end); inner = okI and en and fname(en)
            end
            if inner then p.type = p.type .. "<" .. inner .. ">" end
            local okR, r = pcall(function() return prop:HasAnyPropertyFlags(CPF_ReturnParm) end)
            if okR and r then p.ret = true end
            local okO, o = pcall(function() return prop:HasAnyPropertyFlags(CPF_OutParm) end)
            if okO and o and not p.ret then p.out = true end
            params[#params + 1] = p
        end)
    end)
    return okE and params or nil
end

return UE
