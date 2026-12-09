-- Widget discovery: what UI building blocks does the game offer, and what is on screen right now?
-- Writes widgets.txt (Ctrl+F4). Run it twice for best results: once in the tab menu / HUD during a heist,
-- once in the main menu. Read-only, runs on the key thread like F2/F4 (no hooks).
local Widgets = {}

-- Classes of the game's UI vocabulary we may reuse or copy styling from.
Widgets.LIVE_CLASSES = { "UserWidget" }
-- Property dumps for live widgets whose name contains one of these (tab menu, HUD panels, objective/loot lists).
Widgets.DETAIL_PATTERNS = { "Tab", "Objective", "Scoreboard", "Interaction", "SecureInformation", "Loot", "Challenge",
                            "LocalPlayerStatus", "ActionNotification" }
Widgets.MAX_LIVE, Widgets.MAX_DETAIL, Widgets.MAX_LIST = 600, 12, 400

local function classOf(full) return full:match("^(%S+)") end
local function pathOf(full) return full:match("^%S+%s+(.+)$") or full end

local function props(obj)
    local out = {}
    pcall(function()
        obj:GetClass():ForEachProperty(function(p)
            local ok, n = pcall(function() return p:GetFName():ToString() end)
            local ok2, t = pcall(function() return p:GetClass():GetFName():ToString() end)
            if ok then out[#out + 1] = n .. (ok2 and (" : " .. t) or "") end
        end)
    end)
    return out
end

-- Properties of a live widget with their current values where printable.
local function valueDump(obj)
    local lines = {}
    pcall(function()
        obj:GetClass():ForEachProperty(function(p)
            local n = p:GetFName():ToString()
            local ok, v = pcall(function() return obj[n] end)
            local shown = "?"
            if ok then
                local t = type(v)
                if t == "number" or t == "boolean" or t == "string" then shown = tostring(v)
                elseif v ~= nil then
                    local okS, s = pcall(function() return v:GetFullName() end)
                    if okS then shown = s else
                        local okT, s2 = pcall(function() return v:ToString() end)
                        shown = okT and tostring(s2) or t
                    end
                else shown = "nil" end
            end
            lines[#lines + 1] = "    " .. n .. " = " .. shown
        end)
    end)
    return lines
end

function Widgets.dump(ue, outPath)
    local out = {}
    local function add(s) out[#out + 1] = s end
    local seen = { umg = {}, wbp = {}, fonts = {}, mats = {}, brushes = {} }
    local counts = { umg = 0, wbp = 0, fonts = 0, mats = 0 }

    -- 1. static vocabulary: UMG widget classes, game widget blueprints, fonts, UI materials
    ue.forEachObject(function(full)
        local cls, path = classOf(full), pathOf(full)
        if cls == "Class" and path:find("^/Script/UMG%.") then
            if counts.umg < Widgets.MAX_LIST then counts.umg = counts.umg + 1; seen.umg[#seen.umg + 1] = path end
        elseif cls == "WidgetBlueprintGeneratedClass" and path:find("^/Game/") then
            if counts.wbp < Widgets.MAX_LIST then counts.wbp = counts.wbp + 1; seen.wbp[#seen.wbp + 1] = path end
        elseif (cls == "Font" or cls == "FontFace") and path:find("^/Game/") then
            if counts.fonts < Widgets.MAX_LIST then counts.fonts = counts.fonts + 1; seen.fonts[#seen.fonts + 1] = cls .. " " .. path end
        elseif (cls == "Material" or cls == "MaterialInstanceConstant") and path:find("^/Game/") and path:lower():find("ui") then
            if counts.mats < Widgets.MAX_LIST then counts.mats = counts.mats + 1; seen.mats[#seen.mats + 1] = path end
        end
    end)
    table.sort(seen.umg); table.sort(seen.wbp); table.sort(seen.fonts); table.sort(seen.mats)
    local function section(title, list)
        add("### " .. title .. " (" .. #list .. ")")
        for _, l in ipairs(list) do add("  " .. l) end
        add("")
    end
    section("UMG WIDGET CLASSES (what we can create from Lua: TextBlock, ProgressBar, Border...)", seen.umg)
    section("GAME WIDGET BLUEPRINTS (WBP_*): the game's own screens and HUD parts", seen.wbp)
    section("FONTS", seen.fonts)
    section("UI MATERIALS (names containing 'ui')", seen.mats)

    -- 2. live widgets on screen right now
    local live = {}
    for _, cn in ipairs(Widgets.LIVE_CLASSES) do
        local ok, list = pcall(function() return FindAllOf(cn) end)
        if ok and type(list) == "table" then for _, w in ipairs(list) do live[#live + 1] = w end end
    end
    add("### LIVE WIDGETS (" .. #live .. ", first " .. Widgets.MAX_LIVE .. ")  class | visibility | path")
    local detail = {}
    for i, w in ipairs(live) do
        if i > Widgets.MAX_LIVE then break end
        local okN, full = pcall(function() return w:GetFullName() end)
        if okN then
            local vis = "?"
            pcall(function() vis = tostring(w:GetVisibility()) end)
            add(string.format("  %s | vis=%s | %s", classOf(full), vis, pathOf(full):gsub("^/Engine/Transient%.[^:]*:", "")))
            for _, pat in ipairs(Widgets.DETAIL_PATTERNS) do
                if full:find(pat, 1, true) and #detail < Widgets.MAX_DETAIL and not full:find("WidgetTree_%d+%.[^.]*%.WidgetTree_%d+%.[^.]*%.WidgetTree") then
                    detail[#detail + 1] = w; break
                end
            end
        end
    end
    add("")

    -- 3. property names (with current values) of the most interesting live widgets
    add("### WIDGET DETAILS (properties and current values)")
    for _, w in ipairs(detail) do
        local okN, full = pcall(function() return w:GetFullName() end)
        add("  == " .. (okN and full or "?"))
        for _, l in ipairs(valueDump(w)) do add(l) end
    end

    ue.writeFile(outPath, table.concat(out, "\n") .. "\n")
    ue.log(string.format("widget dump: %d umg classes, %d game widgets, %d fonts, %d live -> %s",
        #seen.umg, #seen.wbp, #seen.fonts, #live, outPath))
end

return Widgets
