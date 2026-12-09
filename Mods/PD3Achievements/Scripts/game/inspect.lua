-- Object inspector: dumps properties WITH values (walking the whole class chain, which widgets.lua's dump did not)
-- of the local player's controller, pawn, player state and what they hold (equipped weapons), and the widget
-- tree of the tab-menu overlay. Read-only. Ctrl+F5 -> player.txt, Ctrl+F6 -> overlay.txt.
local Inspect = {}
Inspect.MAX_LINES, Inspect.MAX_ARRAY = 4000, 12

local function try(f, ...) local ok, v = pcall(f, ...); if ok then return v end end
local function fullName(o) return try(function() return o:GetFullName() end) end
local function isObj(v) return type(v) == "userdata" and fullName(v) ~= nil end

-- Writes every line to disk immediately (flushed): if the game dies inside a native property read, the LAST line of
-- the file names the property that did it.
local Sink = {}
Sink.__index = Sink
function Sink.new(path) local f = io.open(path, "w"); return setmetatable({ f = f, n = 0 }, Sink) end
function Sink:add(line)
    self.n = self.n + 1
    if self.f then self.f:write(line, "\n"); self.f:flush() end
end
function Sink:close() if self.f then self.f:close() end end

-- Property = { name, type } for the whole class chain (own class first).
local function properties(obj)
    local list, cls, guard = {}, try(function() return obj:GetClass() end), 0
    while cls and guard < 12 do
        guard = guard + 1
        local cname = try(function() return cls:GetFullName() end) or "?"
        if cname:find("/Script/CoreUObject.Object", 1, true) or cname:find("Class /Script/Engine.Actor", 1, true)
           or cname:find("Class /Script/UMG.Widget", 1, true) then break end
        pcall(function()
            cls:ForEachProperty(function(p)
                local n = try(function() return p:GetFName():ToString() end)
                local t = try(function() return p:GetClass():GetFName():ToString() end) or "?"
                if n then list[#list + 1] = { n, t } end
            end)
        end)
        cls = try(function() return cls:GetSuperStruct() end)
    end
    return list
end

-- Only plain value types are READ; everything else (structs, arrays, delegates, maps...) is listed by type only,
-- because reading those through Lua is what can crash the game.
local PLAIN = { BoolProperty = 1, IntProperty = 1, Int64Property = 1, UInt32Property = 1, FloatProperty = 1,
                DoubleProperty = 1, StrProperty = 1, NameProperty = 1, ByteProperty = 1, EnumProperty = 1 }
-- Soft/Weak references are NOT read: UE4SS crashes (null FSoftObjectPath copy, EXCEPTION_ACCESS_VIOLATION) when
-- reading an empty SoftObjectProperty (seen in-game on CharacterData.BaseSkeletalMesh).
local OBJECT = { ObjectProperty = 1, ClassProperty = 1 }

local function show(v)
    local t = type(v)
    if t == "number" or t == "boolean" or t == "string" then return tostring(v) end
    if v == nil then return "nil" end
    local g = try(function() return v:get() end)
    if g ~= nil and type(g) ~= "userdata" then return tostring(g) end
    local s = try(function() return v:ToString() end)
    return type(s) == "string" and s or t
end

-- depth 0 = this object's own values only (object-valued properties are shown by name, not followed).
function Inspect.object(obj, depth, sink, seen, indent)
    indent = indent or ""
    local full = fullName(obj) or "?"
    if seen[full] or sink.n > Inspect.MAX_LINES then return end
    seen[full] = true
    sink:add(indent .. "== " .. full)
    for _, pr in ipairs(properties(obj)) do
        local n, t = pr[1], pr[2]
        sink:add(indent .. "  .. " .. n .. " : " .. t)          -- written BEFORE the read (crash marker)
        if PLAIN[t] then
            sink:add(indent .. "  " .. n .. " = " .. show(try(function() return obj[n] end)))
        elseif OBJECT[t] then
            local v = try(function() return obj[n] end)
            local f = v ~= nil and fullName(v) or nil
            sink:add(indent .. "  " .. n .. " -> " .. (f or "nil"))
            local follow = f and depth > 0 and t == "ObjectProperty"
                and not f:find("^BlueprintGeneratedClass") and not f:find("^SceneComponent")
            if follow then Inspect.object(v, depth - 1, sink, seen, indent .. "    ") end
        end
    end
end

-- IMPORTANT (learned from a crash at the key press): calling UFunctions or touching live objects from the key-bind
-- thread is unsafe. Ctrl+1 therefore only ARMS the inspector; the dump runs on the GAME thread, inside a hook callback,
-- the next time you fire your weapon (so the weapon you want identified is in your hands).
Inspect.armedPath = nil
function Inspect.arm(ue, outPath)
    Inspect.armedPath = outPath
    ue.log("player inspect ARMED: fire your weapon once -> " .. outPath)
end

-- Called from a hook callback (game thread) with the local player's ability system component as `asc`.
function Inspect.runIfArmed(asc)
    local path = Inspect.armedPath
    if not path then return end
    Inspect.armedPath = nil
    local sink, seen = Sink.new(path), {}
    print("[PD3Ach] player inspect running -> " .. path .. " (if the game crashes, send this file: its last line names the culprit)")
    -- ASC and player state were dumped successfully already (no weapon there); the pawn is what we need now.
    local roots = {}
    local pawn = try(function() return asc.AvatarActor end) or try(function() return asc.Pawn end)
    if pawn then roots[#roots + 1] = { pawn, 1 } end
    for _, r in ipairs(roots) do Inspect.object(r[1], r[2], sink, seen) end
    sink:close()
    print("[PD3Ach] player inspect done: " .. sink.n .. " lines")
end

-- Recursive widget tree (class | visibility | name) of the HUD overlay that is the tab menu.
local function walk(w, depth, out)
    if depth > 14 or #out > Inspect.MAX_LINES then return end
    local full = fullName(w) or "?"
    local vis = try(function() return w:GetVisibility() end)
    out[#out + 1] = string.rep("  ", depth) .. (full:match("^(%S+)") or "?") .. " | vis=" .. tostring(vis)
        .. " | " .. (full:match("%.([^%.]+)$") or full)
    local n = try(function() return w:GetChildrenCount() end) or 0
    for i = 0, n - 1 do
        local c = try(function() return w:GetChildAt(i) end)
        if c then walk(c, depth + 1, out) end
    end
end

function Inspect.overlay(ue, outPath, className)
    className = className or "WBP_UI_HUD_Overlay_C"
    local out = {}
    local w = try(function() return FindFirstOf(className) end)
    if not w then ue.log("inspect: no live " .. className); return end
    local root = try(function() return w.WidgetTree.RootWidget end)
    out[#out + 1] = "## " .. (fullName(w) or "?")
    if root then walk(root, 0, out) else out[#out + 1] = "(no WidgetTree.RootWidget)" end
    ue.writeFile(outPath, table.concat(out, "\n") .. "\n")
    ue.log("overlay inspect: " .. #out .. " lines -> " .. outPath)
end

return Inspect
