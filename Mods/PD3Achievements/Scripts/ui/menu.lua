-- Achievement menu. Layout/progress-bar logic lives in ui/render.lua; this file owns open/close + filter state.
-- Menu.backend is set from main.lua (ui/umg.lua in game). Without a backend it prints to the UE4SS console.
local VM     = require("ui.viewmodel")
local Render = require("ui.render")
local Format = require("core.format")

local Menu = { open = false, filter = "all", backend = nil, _root = nil }

local FILTERS = { "all", "inprogress", "completed", "blocked" }
function Menu.nextFilter()
    for i, f in ipairs(FILTERS) do
        if f == Menu.filter then Menu.filter = FILTERS[i % #FILTERS + 1]; break end
    end
    Menu.refresh()
end

function Menu.refresh()
    local model = VM.menu(Menu.filter)
    if Menu.backend and Menu._root then return Render.menu(Menu.backend, Menu._root, model) end
    -- console fallback (also handy for verifying logic in game before widgets work)
    print(string.format("[PD3Ach] menu[%s]: %d/%d done, tracking %d/%d",
        Menu.filter, model.completed, model.total, model.trackedCount, model.trackedMax))
    for _, c in ipairs(model.categories) do
        print("  == " .. c.category)
        for _, r in ipairs(c.rows) do
            print(string.format("  [%s]%s %-32s %s %s%s", r.completed and "x" or " ", r.tracked and "*" or " ", r.name,
                r.barText or "          ", r.text, r.note and (" - " .. r.note) or ""))
        end
    end
end

function Menu.toggle()
    Menu.open = not Menu.open
    if Menu.backend then
        Menu._root = Menu._root or Menu.backend.root("menu")
        Menu.backend.setVisible(Menu._root, Menu.open)
    end
    if Menu.open then Menu.refresh() end
    -- TODO(phase 3): switch input mode to UI-only / restore it; wire click -> Tracker.toggle(id) -> Menu.refresh()
end

return Menu
