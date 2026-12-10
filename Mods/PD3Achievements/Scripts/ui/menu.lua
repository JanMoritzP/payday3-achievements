-- Achievement menu. Layout/progress-bar logic lives in ui/render.lua; this file owns open/close, filter and paging.
-- Key handlers only change state; Menu.update() (game thread) draws. Without a backend it prints to the console.
local VM     = require("ui.viewmodel")
local Render = require("ui.render")
local Tracker = require("core.tracker")
local DebugModel = require("ui.debugmodel")

local Menu = { open = false, filter = "all", group = "ALL", page = 1, PAGE = 8, HEIST_PAGE = 12, backend = nil, _root = nil, _dirty = false }

local FILTERS = { "all", "inprogress", "completed" }
function Menu.nextFilter()
    for i, f in ipairs(FILTERS) do
        if f == Menu.filter then Menu.filter = FILTERS[i % #FILTERS + 1]; break end
    end
    Menu.page, Menu._dirty = 1, true
end
function Menu.nextPage() Menu.page = Menu.page + 1; Menu._dirty = true end   -- wraps in Menu.model(): last -> 1
function Menu.prevPage()   -- wraps: page 1 -> last page
    Menu.page = Menu.page - 1
    if Menu.page < 1 then Menu.page = Menu._pages or 1 end
    Menu._dirty = true
end
function Menu.toggle()
    Menu.open = not Menu.open; Menu._dirty = true
    print("[PD3Ach] menu " .. (Menu.open and "open" or "closed") .. " requested")
end
function Menu.reset() Menu._root = nil; Menu._dirty = true; Menu._inputOn = false end

-- Button / card clicks (see Render.menu). Returns true if the menu must be redrawn.
function Menu.click(action)
    if action == "noop" then return
    elseif action == "prev" then Menu.prevPage()
    elseif action == "next" then Menu.nextPage()
    elseif action == "filter" then Menu.nextFilter()
    elseif action == "close" then Menu.open = false; Menu._dirty = true
    elseif action:match("^group:") then Menu.group = action:sub(7); Menu.page = 1; Menu._dirty = true
    else
        local id = action:match("^track:(.+)$")
        if id then
            local ok, why = Tracker.toggle(id)
            if not ok then print("[PD3Ach] cannot track " .. id .. ": " .. tostring(why)) end
            -- only the tiles change: patch them in place instead of rebuilding (a rebuild flickers for a frame)
            if Menu._root and Menu._root.tiles then Menu._patch = true else Menu._dirty = true end
        end
    end
end

-- Ribbon tabs: one per category, except that all "Heist..." categories (Heists, Heist: <name>, Heist Master)
-- share one HEISTS tab, so the ribbon stays short. Categories from other mods get their own tab.
function Menu.groupOf(category)
    if category:match("^Heist") then return "Heists" end
    return category
end

-- Model for the current page: tab ribbon + only PAGE rows of the selected tab (category headers kept).
function Menu.model()
    local full = VM.menu(Menu.filter)
    local groups, seen = { "ALL" }, {}
    local flat = {}
    for _, c in ipairs(full.categories) do
        local g = Menu.groupOf(c.category)
        if not seen[g] then seen[g] = true; groups[#groups + 1] = g end
        if Menu.group == "ALL" or Menu.group == g then
            for _, r in ipairs(c.rows) do flat[#flat + 1] = r end
        end
    end
    -- keep a tab visible even when the current filter empties it
    if not seen[Menu.group] and Menu.group ~= "ALL" then groups[#groups + 1] = Menu.group end
    groups[#groups + 1] = "DEBUG"   -- collection status for the developer (ui/debugmodel.lua)
    full.groups, full.group, full.filter = groups, Menu.group, Menu.filter
    if Menu.group == "DEBUG" then
        local ok, pages = pcall(DebugModel.pages, Menu.filter, 12)
        if not ok then print("[PD3Ach] debug page failed: " .. tostring(pages)); pages = { { category = "Debug: error", rows = {} } } end
        Menu._pages = #pages
        if Menu.page > #pages then Menu.page = 1 end
        local c = pages[Menu.page]
        full.categories, full.page, full.pages = { c }, Menu.page, #pages
        full.layout, full.title, full.debug = "heist", c.category, true
        return full
    end
    if Menu.group == "Heists" then
        -- HEISTS tab: one page per category (Career, Master, then one per heist), up to 12 tiles in 3 columns
        -- a heist with more than HEIST_PAGE achievements continues on the next page ("NAME 1/2")
        local cats = {}
        for _, c in ipairs(full.categories) do
            if Menu.groupOf(c.category) == "Heists" and #c.rows > 0 then
                local parts = math.ceil(#c.rows / Menu.HEIST_PAGE)
                for i = 1, parts do
                    local rows = {}
                    for j = (i - 1) * Menu.HEIST_PAGE + 1, math.min(#c.rows, i * Menu.HEIST_PAGE) do rows[#rows + 1] = c.rows[j] end
                    local name = c.category:gsub("^Heist: ", "")
                    cats[#cats + 1] = { category = c.category, rows = rows, title = parts > 1 and (name .. " " .. i .. "/" .. parts) or name }
                end
            end
        end
        local pages = math.max(1, #cats)
        Menu._pages = pages
        if Menu.page > pages then Menu.page = 1 end
        local c = cats[Menu.page]
        full.categories, full.page, full.pages = c and { { category = c.category, rows = c.rows } } or {}, Menu.page, pages
        full.layout, full.title = "heist", c and c.title or "Heists"
        return full
    end
    local pages = math.max(1, math.ceil(#flat / Menu.PAGE))
    Menu._pages = pages
    if Menu.page > pages then Menu.page = 1 end
    local cats, byName = {}, {}
    for i = (Menu.page - 1) * Menu.PAGE + 1, math.min(#flat, Menu.page * Menu.PAGE) do
        local r = flat[i]
        if not byName[r.category] then byName[r.category] = { category = r.category, rows = {} }; cats[#cats + 1] = byName[r.category] end
        table.insert(byName[r.category].rows, r)
    end
    full.categories, full.page, full.pages = cats, Menu.page, pages
    return full
end

local function console(model)
    print(string.format("[PD3Ach] menu[%s] page %d/%d: %d/%d done, tracking %d/%d", model.filter, model.page, model.pages,
        model.completed, model.total, model.trackedCount, model.trackedMax))
    for _, c in ipairs(model.categories) do
        print("  == " .. c.category)
        for _, r in ipairs(c.rows) do
            print(string.format("  [%s]%s %-32s %s %s%s", r.completed and "x" or " ", r.tracked and "*" or " ", r.name,
                r.barText or "          ", r.text, r.note and (" - " .. r.note) or ""))
        end
    end
end

-- Game thread. Polls button clicks while open; rebuilds only when something changed.
function Menu.update()
    local b = Menu.backend
    if b and Menu._root and b.alive and not b.alive(Menu._root) then   -- destroyed with the level: rebuild
        Menu._root, Menu._inputOn, Menu._dirty = nil, false, true
    end
    if b and Menu.open and Menu._root and b.pollClicks then
        local tracing = (Menu._polls or 0) < 2 and b.traceBegin
        if tracing then Menu._polls = (Menu._polls or 0) + 1; b.traceBegin("menu click poll #" .. Menu._polls) end
        for _, a in ipairs(b.pollClicks(Menu._root)) do
            print("[PD3Ach] menu click: " .. tostring(a))
            local ok, err = pcall(Menu.click, a)
            if not ok then print("[PD3Ach] menu click '" .. tostring(a) .. "' failed: " .. tostring(err)) end
        end
        if tracing then b.traceEnd() end
    end
    if Menu._patch and not Menu._dirty and Menu.open and Menu._root then
        Menu._patch = false
        local ok, err = pcall(Render.patchMenu, b, Menu._root, Menu.model())
        if not ok then print("[PD3Ach] menu patch failed: " .. tostring(err)); Menu._dirty = true end
    end
    if not Menu._dirty then return end
    Menu._dirty, Menu._patch = false, false
    if not b then if Menu.open then console(Menu.model()) end; return end
    if not Menu.open then
        if Menu._root then b.setVisible(Menu._root, false) end
        if Menu._inputOn and b.setMenuInput then Menu._inputOn = false; b.setMenuInput(false) end
        return
    end
    local tracing = (Menu._builds or 0) < 1 and b.traceBegin   -- first build only: tracing slows the build down
    if tracing then Menu._builds = (Menu._builds or 0) + 1; b.traceBegin("menu build #" .. Menu._builds) end
    Menu._root = Menu._root or b.root("menu")
    if Menu._root then
        local ok, err = pcall(Render.menu, b, Menu._root, Menu.model())
        if not ok then print("[PD3Ach] menu build failed: " .. tostring(err)) end
        if (Menu._builds or 0) <= 3 and Menu._root.buttons then print("[PD3Ach] menu built: " .. #Menu._root.buttons .. " clickable buttons") end
        b.setVisible(Menu._root, true)
        if not Menu._inputOn and b.setMenuInput then Menu._inputOn = true; b.setMenuInput(true, Menu._root) end
    end
    if tracing then b.traceEnd() end
end

-- Kept for callers that want an immediate console dump (tests, F-keys without widgets).
function Menu.refresh() Menu._dirty = true; Menu.update() end

return Menu
