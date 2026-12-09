-- Tracked-achievements panel shown while the tab (objectives/stats) menu is held.
-- SKELETON: view-model real, rendering is TODO (PLAN.md phase 4).
local VM = require("ui.viewmodel")

local Hud = { visible = false, _widget = nil }

function Hud.render()
    local rows = VM.hud()
    if not Hud._widget then
        for _, r in ipairs(rows) do print(string.format("[PD3Ach] HUD %s %s", r.name, r.text)) end
        return
    end
    -- TODO(phase 4): update the TextBlock/ProgressBar per row (max 3).
end

function Hud.show() Hud.visible = true;  Hud.render() end
function Hud.hide() Hud.visible = false end  -- TODO: collapse widget

return Hud
