-- Game-thread scheduler. Everything that touches widgets (or calls UFunctions) must run here: earlier crashes came
-- from doing that on the key-press thread. Three ways in, the first that is proven to work wins:
--   1. LoopInGameThreadWithDelay  (newer UE4SS: "all delayed actions execute on the game thread")
--   2. LoopAsync + ExecuteInGameThread (uses the ProcessEvent hook when EngineTick hooking is off, as in PD3's setup)
--   3. pump(): called from our own hook callbacks, which already run on the game thread (always works in a heist)
-- Each method logs once when it first actually runs, so UE4SS.log shows which one is alive.
local GT = { INTERVAL = 0.2, _fns = {}, _last = -1e9, _clock = os.clock, seen = {}, method = nil }

local function log(m) print("[PD3Ach] " .. m) end

-- fn runs every INTERVAL seconds on the game thread.
function GT.every(fn) GT._fns[#GT._fns + 1] = fn end

local function run(how)
    if not GT.seen[how] then
        GT.seen[how] = true
        log("game thread reached via " .. how)
        if not GT.method then GT.method = how end
    end
    local now = GT._clock()
    if now - GT._last < GT.INTERVAL * 0.75 then return end   -- several sources may fire: run at most once per tick
    GT._last = now
    for _, fn in ipairs(GT._fns) do
        local ok, err = pcall(fn)
        if not ok then log("game-thread task error: " .. tostring(err)) end
    end
end

-- Called from hook callbacks (game thread). Cheap when called often.
function GT.pump() run("hook") end

function GT.start()
    local ms = math.floor(GT.INTERVAL * 1000)
    log(string.format("game thread methods: LoopInGameThreadWithDelay=%s ExecuteInGameThread=%s ProcessEventAvailable=%s EngineTickAvailable=%s",
        tostring(LoopInGameThreadWithDelay ~= nil), tostring(ExecuteInGameThread ~= nil),
        tostring(ProcessEventAvailable), tostring(EngineTickAvailable)))
    if LoopInGameThreadWithDelay then
        local ok, err = pcall(LoopInGameThreadWithDelay, ms, function() run("LoopInGameThreadWithDelay") end)
        if ok then return end
        log("LoopInGameThreadWithDelay failed: " .. tostring(err))
    end
    if ExecuteInGameThread and LoopAsync then
        LoopAsync(ms, function()
            pcall(ExecuteInGameThread, function() run("ExecuteInGameThread") end)
            return false
        end)
    end
end

return GT
