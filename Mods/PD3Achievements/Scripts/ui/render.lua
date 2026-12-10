-- Backend-independent renderer: turns view-models into widget calls.
-- A backend implements (all handles opaque):
--   root(name) -> container          clear(container)
--   addBox(parent, kind, action) -> h  kind: "column" | "row" | "card"; with action the card is clickable
--   addButton(parent, label, action) -> h   (optional; clicks come back via the backend's pollClicks)
--   addText(parent, text, style) -> h    style: "header" | "title" | "value" | "note" | "category"
--   addBar(parent, fraction, state) -> h state: "active"|"completed"|"locked"|"toast"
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
--                                ==========------  (only multi-step)    + "Requires: ..." when locked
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
local FILTER_LABEL = { all = "ALL", inprogress = "IN PROGRESS", completed = "COMPLETED" }
-- PD3 loadout-screen layout (needs a backend with addFrame/addLine, i.e. ui/umg.lua):
--   ACHIEVEMENTS  // COMBAT                                  12 / 220 UNLOCKED
--   //TRACKING 1 / 3//
--   / ALL  COMBAT  [SPECIAL ENEMIES]  ...  /        <- tab strip, selected tab solid green + underline
--  |+-------------------+ +-------------------+     <- dark panel with a green left edge, 2 x 4 tile grid
--  ||Name     TRACKED   | |Name               |        (outlined tiles, fixed size: nothing moves)
--  ||description        | |description        |
--  ||====-----  37 / 100| |...                |
--   [F7] CLOSE        [< PREV]  PAGE 1 / 4  [NEXT >]        [FILTER: ALL]  <- orange action button
local COLS, ROWS, TILE_H, GAP = 2, 4, 92, 10

-- Status label in a tile's top-right corner (kept as a handle so a track click can update it in place).
local function status(r, category)
    if r.label then return r.label, r.labelStyle or "tileCat" end   -- DEBUG rows bring their own corner label
    if r.completed then return "UNLOCKED", "unlocked" end
    if r.tracked then return "TRACKED", "unlocked" end
    if category then return string.upper((category:gsub("^Heist: ", ""))), "tileCat" end
    return "", "tileCat"
end

local function tile(b, parent, r, category)
    local F = b.F
    local sel = r.tracked
    local t = b.addFrame(parent, { action = r.action or ("track:" .. r.id), color = F.tile, hover = F.tileHover,
        outline = sel and F.outlineSel or F.outline, outlineWidth = sel and 2 or 1, pad = { 14, 8, 14, 8 },
        height = TILE_H, fill = true, slotPad = { 0, 0, GAP, 0 } })
    if not t then return end
    local top = b.addBox(t, "line")
    local name = b.addBox(top, "fill")
    b.addText(name, r.name, r.status == "locked" and "tileDim" or "tileTitle", "clip")
    local label, style = status(r, category)
    local st = b.addText(top, label, style, "right")
    b.addText(t, r.note or r.description or "", "tileDim", "clip")
    b.addBox(t, "fill")                                   -- pushes the progress line to the bottom of the tile
    local bottom = b.addBox(t, "line")
    local barCol = b.addBox(bottom, "fill")
    if r.showBar then b.addBar(barCol, r.fraction, r.completed and "completed" or r.status) end
    b.addLine(bottom, 14, 1, b.C.clear)
    b.addText(bottom, r.text, "progress", "right")
    return { frame = t, status = st, category = category, tracked = sel }
end

-- Track click: update outline + status of the visible tiles and the tracking line in place (no rebuild = no flicker).
function Render.patchMenu(b, root, model)
    local F = b.F
    if root.tag then b.setText(root.tag, Render.tagLine(model)) end
    for _, c in ipairs(model.categories) do
        for _, r in ipairs(c.rows) do
            local h = root.tiles and root.tiles[r.id]
            if h and h.tracked ~= r.tracked then
                h.tracked = r.tracked
                if b.setOutline then b.setOutline(h.frame, r.tracked and F.outlineSel or F.outline, r.tracked and 2 or 1) end
                local label, style = status(r, h.category)
                if b.setTextStyle then b.setTextStyle(h.status, label, style) else b.setText(h.status, label) end
            end
        end
    end
end
function Render.tagLine(model)
    return string.format("//TRACKING %d / %d - CLICK AN ACHIEVEMENT TO TRACK IT//", model.trackedCount, model.trackedMax)
end

-- Height budget (design px, the engine scales it to the screen): everything below must fit the menu's fixed
-- 700 px (16 px padding top + bottom), or the bottom bar is clipped away.
--   title ~58 + tag ~16 + tabs ~44 + panel 4 * (92 + 10) + 20 = 428 + bottom bar ~50  =  ~600
local function loadoutMenu(b, root, model)
    local F = b.F
    -- title
    local head = b.addBox(root, "row")
    b.addText(head, "ACHIEVEMENTS", "hero")
    b.addText(head, "   // " .. string.upper(model.title or (model.group == "ALL" and "All achievements" or model.group)), "sub")
    b.addBox(head, "fill")
    b.addText(head, string.format("%d / %d UNLOCKED", model.completed, model.total), "progress", "right")
    root.tiles = {}
    root.tag = b.addText(root, Render.tagLine(model), "tag")
    -- tab strip: one line, fixed order, only the highlight moves
    local strip = b.addFrame(root, { color = F.strip, pad = { 10, 0, 10, 0 }, row = true, slotPad = { 0, 10, 0, 8 } })
    b.addText(strip, "/", "slash")
    for _, g in ipairs(model.groups or {}) do
        local on = g == model.group
        local tab = b.addFrame(strip, { action = "group:" .. g, color = on and F.tabSel or b.C.clear,
            hover = on and F.tabSel or F.tabHover, pad = { 12, 7, 12, 0 }, valign = 2, slotPad = { 2, 0, 2, 0 } })
        b.addText(tab, string.upper(g), on and "tabSel" or "tab")
        b.addLine(tab, nil, 2, on and F.tabLine or b.C.clear, { 0, 6, 0, 0 })
    end
    b.addBox(strip, "fill")
    b.addText(strip, "/", "slash")
    -- panel with green left edge + tile grid
    local panel = b.addFrame(root, { color = F.panel, row = true, height = ROWS * (TILE_H + GAP) + GAP * 2 })
    b.addLine(panel, 3, nil, F.edge)
    local grid = b.addBox(panel, "fill")
    b.addLine(grid, nil, GAP * 2, b.C.clear)
    local rows = {}
    for _, c in ipairs(model.categories) do for _, r in ipairs(c.rows) do rows[#rows + 1] = r end end
    local showCat = model.group == "ALL"
    local cols = model.layout == "heist" and 3 or COLS     -- a heist page holds up to 12 achievements
    for y = 1, ROWS do
        local line = b.addBox(grid, "line")
        b.addLine(line, GAP * 2, nil, b.C.clear)
        for x = 1, cols do
            local r = rows[(y - 1) * cols + x]
            if r then root.tiles[r.id] = tile(b, line, r, showCat and r.category)
            else b.addFrame(line, { height = TILE_H, fill = true, slotPad = { 0, 0, GAP, 0 } }) end   -- keeps the grid shape
        end
        b.addLine(line, GAP, nil, b.C.clear)
        b.addLine(grid, nil, GAP, b.C.clear)
    end
    if #rows == 0 then b.addText(grid, "   Nothing here for this filter.", "tileDim") end
    -- bottom bar: key hint left, paging centre, orange action right
    local bar = b.addBox(root, "row")
    local close = b.addFrame(bar, { action = "close", row = true, color = b.C.clear, hover = F.navHover, pad = { 4, 4, 10, 4 }, valign = 2,
        slotPad = { 0, 8, 0, 0 } })
    local cap = b.addFrame(close, { color = F.keycap, pad = { 7, 1, 7, 1 }, valign = 2 })
    b.addText(cap, "F7", "key")
    b.addText(close, "  CLOSE", "keyLabel")
    b.addBox(bar, "fill")
    local prev = b.addFrame(bar, { action = "prev", color = F.nav, hover = F.navHover, outline = F.outline, pad = { 16, 6, 16, 6 }, valign = 2, slotPad = { 0, 8, 0, 0 } })
    b.addText(prev, "<  PREV", "tabSel")
    local pg = b.addFrame(bar, { width = 130, valign = 2, slotPad = { 0, 8, 0, 0 } })
    b.addText(pg, string.format("%s %d / %d", (model.layout == "heist" and not model.debug) and "HEIST" or "PAGE", model.page or 1, model.pages or 1), "progress", "center")
    local nxt = b.addFrame(bar, { action = "next", color = F.nav, hover = F.navHover, outline = F.outline, pad = { 16, 6, 16, 6 }, valign = 2, slotPad = { 0, 8, 0, 0 } })
    b.addText(nxt, "NEXT  >", "tabSel")
    b.addBox(bar, "fill")
    local flt = b.addFrame(bar, { action = "filter", color = F.orange, hover = F.orangeHover, pad = { 24, 6, 24, 6 }, width = 240, valign = 2,
        slotPad = { 0, 8, 0, 0 } })
    b.addText(flt, "FILTER: " .. (FILTER_LABEL[model.filter or "all"] or "ALL"), "action", "center")
end

function Render.menu(b, root, model)
    b.clear(root)
    if b.addFrame and b.addLine and b.F then return loadoutMenu(b, root, model) end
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
