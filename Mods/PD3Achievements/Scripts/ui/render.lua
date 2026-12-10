-- Backend-independent renderer: turns view-models into widget calls.
-- A backend implements (all handles opaque):
--   root(name) -> container          clear(container)
--   addBox(parent, kind, action) -> h  kind: "column" | "row" | "card"; with action the card is clickable
--   addButton(parent, label, action) -> h   (optional; clicks come back via the backend's pollClicks)
--   addText(parent, text, style) -> h    style: "header" | "title" | "value" | "note" | "category"
--   addBar(parent, fraction, state) -> h state: "active"|"completed"|"locked"|"blocked"|"toast"
--   setText(h, text)  setBar(h, fraction, state)  setVisible(h, bool)
-- UE4SS implementation: ui/umg.lua.  Test double: tests/ui_test.lua.
local Render = {}

local function buildRow(b, parent, r, action)
    local h = { id = r.id }
    h.box   = b.addBox(parent, "card", action)
    h.title = b.addText(h.box, r.name, "title")
    h.bar   = b.addBar(h.box, r.fraction, r.status)   -- always created so pooled rows can reuse it
    h.text  = b.addText(h.box, r.text, "value")
    h.note  = b.addText(h.box, r.note or "", "note")
    return h
end

local function updateRow(b, h, r)
    h.id = r.id
    b.setText(h.title, r.name)
    b.setVisible(h.bar, r.showBar)                       -- no bar for one-step achievements
    if r.showBar then b.setBar(h.bar, r.fraction, r.completed and "completed" or r.status) end
    b.setText(h.text, r.text)
    b.setText(h.note, r.note or "")
    b.setVisible(h.note, r.note ~= nil)
end

-- Compact menu card (~3 lines):  Name [TRACKED] ........ 37 / 100 kills
--                                description
--                                ==========------  (only multi-step)    + "Requires: ..." when locked/blocked
local function menuRow(b, parent, r)
    local card = b.addBox(parent, "card", "track:" .. r.id)
    local top = b.addBox(card, "row")
    local left = b.addBox(top, "fill")
    b.addText(left, r.name, "title")
    b.addText(left, r.description or "", "note")
    if r.tracked then b.addText(top, "TRACKED", "tracked", "right") end
    b.addText(top, r.text, "value", "right")
    if r.showBar then b.addBar(card, r.fraction, r.completed and "completed" or r.status) end
    if r.note then b.addText(card, r.note, "note") end
end

-- Full menu (rebuilt on open / filter change / page change / track click).
-- Clickable: the button row (prev / next / filter / close) and every achievement card (click = track / untrack).
local FILTER_LABEL = { all = "ALL", inprogress = "IN PROGRESS", completed = "COMPLETED", blocked = "BLOCKED" }
function Render.menu(b, root, model)
    b.clear(root)
    b.addText(root, string.format("ACHIEVEMENTS   %d / %d", model.completed, model.total), "header")
    if b.addButton then
        -- category ribbon (tabs keep their place; only the highlight moves)
        if model.groups then
            local ribbon = b.addBox(root, "wrap")
            for _, g in ipairs(model.groups) do b.addButton(ribbon, string.upper(g), "group:" .. g, g == model.group) end
        end
        -- navigation: left-anchored PREV / NEXT / FILTER, right-anchored PAGE + CLOSE (a spacer takes the slack,
        -- so changing labels never push the other buttons around)
        local bar = b.addBox(root, "row")
        b.addButton(bar, "<  PREV", "prev")
        b.addButton(bar, "NEXT  >", "next")
        b.addButton(bar, "FILTER: " .. (FILTER_LABEL[model.filter or "all"] or "ALL"), "filter")
        b.addBox(bar, "fill")
        b.addText(bar, string.format("PAGE %d / %d", model.page or 1, model.pages or 1), "value", "right")
        b.addText(bar, "   ", "value")
        b.addButton(bar, "CLOSE", "close")
        b.addText(root, string.format("Tracked %d / %d  -  click an achievement to track / untrack it", model.trackedCount, model.trackedMax), "note")
    else
        b.addText(root, string.format("Filter: %s   Page %d / %d   Tracked %d / %d", model.filter or "all",
            model.page or 1, model.pages or 1, model.trackedCount, model.trackedMax), "note")
    end
    for _, c in ipairs(model.categories) do
        b.addText(root, string.upper(c.category), "category")
        for _, r in ipairs(c.rows) do menuRow(b, root, r) end
    end
end

-- Pooled panel: `state` keeps up to `max` rows; extra slots are hidden. Updates in place (cheap, per tick).
local function pooled(b, panel, state, rows, max)
    state.rows = state.rows or {}
    for i = 1, max do
        local r = rows[i]
        if r then
            if not state.rows[i] then state.rows[i] = buildRow(b, panel, r) end
            updateRow(b, state.rows[i], r)
            b.setVisible(state.rows[i].box, true)
        elseif state.rows[i] then
            b.setVisible(state.rows[i].box, false)
        end
    end
end

-- Tracked achievements, shown while the tab menu is held (max 3 rows).
function Render.hud(b, panel, state, rows) pooled(b, panel, state, rows, 3) end

-- Progress popups; a completed one is rendered as a full gold bar.
function Render.toasts(b, panel, state, rows)
    for _, r in ipairs(rows) do
        if r.kind == "completed" then r.text = "Unlocked!  " .. r.name; r.name = "ACHIEVEMENT UNLOCKED" end
    end
    pooled(b, panel, state, rows, 3)
end

return Render
