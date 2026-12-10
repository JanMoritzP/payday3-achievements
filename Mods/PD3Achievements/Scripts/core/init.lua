-- Wires the core together: load definitions, restore save, autosave.
local Registry = require("core.registry")
local Progress = require("core.progress")
local Tracker  = require("core.tracker")
local Storage  = require("core.storage")
local Events   = require("core.events")
local Extensions = require("core.extensions")

local Core = { savePath = nil }

function Core.init(opts)
    Core.savePath = opts.savePath
    -- custom names / descriptions (texts.lua next to the mod, made with tools/text_editor.html)
    if opts.texts then Registry.setTexts(opts.texts)
    elseif opts.textsPath then Registry.setTexts(Storage.load(opts.textsPath)) end
    for _, loader in ipairs(opts.definitions or {}) do loader(Registry) end
    local ok, err = Registry.finalize()
    if not ok then error("[PD3Ach] invalid achievement definitions: " .. err) end
    local saved = Core.savePath and Storage.load(Core.savePath) or {}
    Progress.import(saved.progress)
    Tracker.import(saved.tracked)
    Progress.start()
    Tracker.start()
end

function Core.save()
    if not Core.savePath then return false end
    local ok = Storage.save(Core.savePath, { progress = Progress.export(), tracked = Tracker.export() })
    if ok then Progress.clearDirty(); Tracker.clearDirty() end
    return ok
end

-- Call periodically (and on level end / quit); only writes if something changed.
function Core.saveIfDirty()
    if Progress.isDirty() or Tracker.isDirty() then return Core.save() end
end

Core.Extensions = Extensions
Core.Events, Core.Registry, Core.Progress, Core.Tracker = Events, Registry, Progress, Tracker
return Core
