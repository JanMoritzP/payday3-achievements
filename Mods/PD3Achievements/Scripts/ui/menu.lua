-- Achievement menu renderer (UE4SS / UMG). SKELETON: the view-model is real,
-- widget construction is the part that must be finished against the live game.
-- See PLAN.md phase 3.
local VM = require("ui.viewmodel")

local Menu = { open = false, filter = "all", _widget = nil }

function Menu.build()
    -- TODO(phase 3): construct the widget tree. Two viable routes:
    --  A) Spawn a pre-made UMG widget blueprint (shipped as a .pak) via
    --     StaticFindObject/LoadAsset + WidgetBlueprintLibrary:Create(), then
    --     fill rows through exposed variables/functions.
    --  B) Build widgets in Lua: StaticConstructObject(UserWidget / CanvasPanel /
    --     TextBlock / ProgressBar...) and assemble the tree. No pak needed, more code.
    -- Add the widget with :AddToViewport(zOrder) and set input mode to UI-only.
    return nil
end

function Menu.refresh()
    local model = VM.menu(Menu.filter)
    if not Menu._widget then
        -- Fallback until UI exists: dump to UE4SS console so logic is verifiable in-game.
        print(string.format("[PD3Ach] menu: %d/%d done, tracking %d/%d",
            model.completed, model.total, model.trackedCount, model.trackedMax))
        for _, c in ipairs(model.categories) do
            print("  == " .. c.category)
            for _, r in ipairs(c.rows) do
                print(string.format("  [%s]%s %s (%s)%s", r.completed and "x" or " ", r.tracked and "*" or " ", r.name, r.text, r.note and (" - " .. r.note) or ""))
            end
        end
        return
    end
    -- TODO(phase 3): push `model` into the widget.
end

function Menu.toggle()
    Menu.open = not Menu.open
    if Menu.open then
        Menu._widget = Menu._widget or Menu.build()
        Menu.refresh()
    else
        -- TODO(phase 3): RemoveFromParent + restore game input mode.
    end
end

return Menu
