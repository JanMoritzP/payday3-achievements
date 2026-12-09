-- Object inspector: dumps properties WITH values (walking the whole class chain, which widgets.lua's dump did not)
-- of the local player's controller, pawn, player state and what they hold (equipped weapons), and the widget
-- tree of the tab-menu overlay. Read-only. Ctrl+F5 -> player.txt, Ctrl+F6 -> overlay.txt.
local Inspect = {}
Inspect.MAX_LINES, Inspect.MAX_ARRAY = 4000, 12

local function try(f, ...) local ok, v = pcall(f, ...); if ok then return v end end
local function fullName(o) return try(function() return o:GetFullName() end) end
local function isObj(v) return type(v) == "userdata" and fullName(v) ~= nil end

local function properties(obj)
    local list, cls = {}, try(function() return obj:GetClass() end)
    local guard = 0
    while cls and guard < 12 do
        guard = guard + 1
        local cname = try(function() return cls:GetFullName() end) or "?"
        if cname:find("/Script/CoreUObject.Object", 1, true) or cname:find("Class /Script/Engine.Actor", 1, true)
           or cname:find("Class /Script/UMG.Widget", 1, true) then break end
        pcall(function()
            cls:ForEachProperty(function(p)
                local n = try(function() return p:GetFName():ToString() end)
                if n then list[#list + 1] = n end
            end)
        end)
        cls = try(function() return cls:GetSuperStruct() end)
    end
    return list
end

local function show(v)
    local t = type(v)
    if t == "number" or t == "boolean" or t == "string" then return tostring(v) end
    if v == nil then return "nil" end
    local g = try(function() return v:get() end)
    if g ~= nil and g ~= v and type(g) ~= "userdata" then return tostring(g) end
    local s = try(function() return v:ToString() end)
    if type(s) == "string" then return s end
    local f = fullName(v)
    return f or t
end

function Inspect.object(obj, depth, out, seen, indent)
    indent = indent or ""
    local full = fullName(obj) or "?"
    if seen[full] or #out > Inspect.MAX_LINES then return end
    seen[full] = true
    out[#out + 1] = indent .. "== " .. full
    for _, n in ipairs(properties(obj)) do
        local v = try(function() return obj[n] end)
        if v ~= nil and isObj(v) then
            out[#out + 1] = indent .. "  " .. n .. " -> " .. (fullName(v) or "?")
            if depth > 0 then Inspect.object(v, depth - 1, out, seen, indent .. "    ") end
        elseif v ~= nil and type(v) == "userdata" and try(function() return v:GetArrayNum() end) then
            local count = try(function() return v:GetArrayNum() end) or 0
            out[#out + 1] = indent .. "  " .. n .. " = array[" .. count .. "]"
            for i = 1, math.min(count, Inspect.MAX_ARRAY) do
                local el = try(function() return v[i] end)
                if el ~= nil and isObj(el) then
                    out[#out + 1] = indent .. "    [" .. i .. "] " .. (fullName(el) or "?")
                    if depth > 0 then Inspect.object(el, depth - 1, out, seen, indent .. "      ") end
                elseif el ~= nil then out[#out + 1] = indent .. "    [" .. i .. "] " .. show(el) end
            end
        else
            out[#out + 1] = indent .. "  " .. n .. " = " .. show(v)
        end
    end
end

function Inspect.player(ue, outPath)
    local out, seen = {}, {}
    local pc = try(function() return FindFirstOf("BP_PlayerController_C") end)
    if not pc then ue.log("inspect: no BP_PlayerController_C (are you in a heist?)"); return end
    local pawn = try(function() return pc:GetPawn() end) or try(function() return pc.Pawn end)
    local ps = try(function() return pc.PlayerState end)
    for _, o in ipairs({ pawn, ps, pc }) do if o then Inspect.object(o, 2, out, seen) end end
    ue.writeFile(outPath, table.concat(out, "\n") .. "\n")
    ue.log("player inspect: " .. #out .. " lines -> " .. outPath)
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
