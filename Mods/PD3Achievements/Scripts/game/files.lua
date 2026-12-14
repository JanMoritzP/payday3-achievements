-- Where the mod writes things. Everything collected goes to Mods/PD3Achievements/data/ (the folder ships with the
-- mod: Lua cannot create folders without flashing a console window). Files of one game session carry the session's
-- start time in their name, so nothing from an earlier session is ever overwritten:
--   data/session_2026-12-14_15-30-12.lua   what THIS session collected (send these)
--   data/log_2026-12-14_15-30-12.txt       every [PD3Ach] log line of the session (UE4SS.log is overwritten each start)
--   data/collected.lua (+ .2.lua copy)     everything so far, merged (DEBUG tab)
--   data/state.lua (+ .2.lua copy)         auto-recording bookkeeping (crash protection)
-- If data/ is missing (old install), the files go next to the mod with a "data_" prefix instead.
local Storage = require("core.storage")

local Files = { dir = nil, stamp = nil, _log = nil }

function Files.init(modDir, stamp)
    Files.stamp = stamp or os.date("%Y-%m-%d_%H-%M-%S")
    local probe = modDir .. "data/.write_test"
    local f = io.open(probe, "w")
    if f then f:close(); os.remove(probe); Files.dir = modDir .. "data/"
    else Files.dir = modDir .. "data_" end
    return Files.dir
end

-- data file with a fixed name ("collected.lua")
function Files.path(name) return (Files.dir or "./") .. name end
-- data file of this session ("session" .. "_<stamp>.lua"); ext defaults to ".lua"
function Files.session(kind, ext) return Files.path(kind .. "_" .. (Files.stamp or "nostamp") .. (ext or ".lua")) end

-- Mirror every "[PD3Ach]" print into the session log, flushed line by line (survives a crash). Ids are redacted.
function Files.mirrorPrint(redact)
    local original = print
    Files._print = original
    print = function(...)
        original(...)
        local parts = {}
        for i = 1, select("#", ...) do parts[#parts + 1] = tostring((select(i, ...))) end
        local line = table.concat(parts, "\t")
        local ok = pcall(function()
            if not Files._log then Files._log = io.open(Files.session("log", ".txt"), "a") end
            if Files._log then
                Files._log:write(os.date("%H:%M:%S "), redact and redact(line) or line, "\n")
                Files._log:flush()
            end
        end)
        if not ok then Files._log = nil end
    end
end

Files.storage = Storage
return Files
