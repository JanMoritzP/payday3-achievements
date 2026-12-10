-- Achievement menu. Layout/progress-bar logic lives in ui/render.lua; this file owns open/close, filter and paging.
-- Key handlers only change state; Menu.update() (game thread) draws. Without a backend it prints to the console.
local VM     = require("ui.viewmodel")
local Render = require("ui.render")

local Menu = { open = false, filter = "all", page = 1, PAGE = 8, backend = nil, _root = nil, _dirty = false }

local FILTERS = { "all", "inprogress", "completed", "blocked" }
function Menu.nextFilter()
    for i, f in ipairs(FILTERS) do
        if f == Menu.filter then Menu.filter = FILTERS[i % #FILTERS + 1]; break end
    end
    Menu.page, Menu._dirty = 1, true
end
function Menu.nextPage() Menu.page = Menu.page + 1; Menu._dirty = true end
function Menu.prevPage() Menu.page = math.max(1, Menu.page - 1); Menu._dirty = true end
function Menu.toggle() Menu.open = not Menu.open; Menu._dirty = true end
function Menu.reset() Menu._root = nil; Menu._dirty = true end

-- Model for the current page: the same shape as VM.menu, with only PAGE rows (category headers kept).
function Menu.model()
    local full = VM.menu(Menu.filter)
    local flat = {}
    for _, c in ipairs(full.categories) do for _, r in ipairs(c.rows) do flat[#flat + 1] = r end end
    local pages = math.max(1, math.ceil(#flat / Menu.PAGE))
    if Menu.page > pages then Menu.page = 1 end
    local cats, byName = {}, {}
    for i = (Menu.page - 1) * Menu.PAGE + 1, math.min(#flat, Menu.page * Menu.PAGE) do
        local r = flat[i]
        if not byName[r.category] then byName[r.category] = { category = r.category, rows = {} }; cats[#cats + 1] = byName[r.category] end
        table.insert(byName[r.category].rows, r)
    end
    full.categories, full.page, full.pages, full.filter = cats, Menu.page, pages, Menu.filter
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

-- Game thread. Rebuilds only when something changed.
function Menu.update()
    if not Menu._dirty then return end
    Menu._dirty = false
    local b = Menu.backend
    if not b then if Menu.open then console(Menu.model()) end; return end
    if not Menu.open then
        if Menu._root then b.setVisible(Menu._root, false) end
        return
    end
    Menu._root = Menu._root or b.root("menu")
    b.setVisible(Menu._root, true)
    Render.menu(b, Menu._root, Menu.model())
end

-- Kept for callers that want an immediate console dump (tests, F-keys without widgets).
function Menu.refresh() Menu._dirty = true; Menu.update() end

return Menu
