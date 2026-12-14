-- Game-thread scheduler. Everything that touches widgets (or calls UFunctions) must run here: earlier crashes came
-- from doing that on the key-press thread. Two ways in:
--   1. LoopAsync + ExecuteInGameThread (runs from the ProcessEvent hook; works in menus and in heists)
--   2. pump(): called from our own hook callbacks, which already run on the game thread
-- Each method logs once when it first actually runs, so UE4SS.log shows which one is alive.
local GT = { INTERVAL = 0.05, TICK = 0.05, _fns = {}, _last = -1e9, _clock = os.clock, seen = {}, method = nil }

local function log(m) print("[PD3Ach] " .. m) end

-- fn runs every INTERVAL seconds on the game thread.
function GT.every(fn) GT._fns[#GT._fns + 1] = fn end
-- fn runs once, on the next game-thread tick (not while a level is loading).
GT._once = {}
function GT.later(fn) GT._once[#GT._once + 1] = fn end

local function run(how)
    if not GT.seen[how] then
        GT.seen[how] = true
        log("game thread reached via " .. how)
        if not GT.method then GT.method = how end
    end
    local now = GT._clock()
    if GT.paused and now - (GT.pausedAt or now) > GT.MAX_PAUSE then   -- the "level loaded" hook never came
        log(string.format("game thread was paused %.0fs without a level-loaded signal: resuming", now - GT.pausedAt))
        GT.paused = false
    end
    if GT.paused or now < (GT.resumeAt or 0) then return end   -- a level is loading: widgets are being torn down
    if now - GT._last < GT.INTERVAL * 0.75 then return end   -- several sources may fire: run at most once per tick
    if GT._running then return end   -- engine calls made by our own work can re-enter: never nest
    GT._running = true
    GT._last = now
    GT.lastRun = now
    for i, fn in ipairs(GT._fns) do
        local ok, err = xpcall(fn, debug and debug.traceback or tostring)
        if not ok then GT.taskError(i, err) end
    end
    if #GT._once > 0 then
        local list = GT._once
        GT._once = {}
        for _, fn in ipairs(list) do
            local ok, err = pcall(fn)
            if not ok then log("game-thread one-shot error: " .. tostring(err)) end
        end
    end
    GT._running = false
end

-- Task errors are logged with their stack trace (the 2026-12-14 log only said "bad argument #2 to '?'", which
-- names neither the task nor the line); the same error is logged at most 3 times.
GT._errors = {}
function GT.taskError(i, err)
    local key = tostring(i) .. tostring(err):match("^[^\n]*")
    local n = (GT._errors[key] or 0) + 1
    GT._errors[key] = n
    if n <= 3 then log("game-thread task #" .. tostring(i) .. " error: " .. tostring(err)) end
end

-- Level loading: stop all UI work until the new level is up (plus a short grace period).
GT.MAX_PAUSE = 20
function GT.pause() GT.paused = true; GT.pausedAt = GT._clock() end
function GT.resume(delay) GT.paused = false; GT.resumeAt = GT._clock() + (delay or 0) end
-- One line for the log: is the UI loop alive? (printed when F7 is pressed)
function GT.status()
    local now = GT._clock()
    return string.format("ui loop: %s, last ran %s ago", GT.paused and "PAUSED (level loading)" or "running",
        GT.lastRun and string.format("%.1fs", now - GT.lastRun) or "never")
end

-- Called from hook callbacks (game thread). Cheap when called often.
function GT.pump() run("hook") end

-- NOTE: LoopInGameThreadWithDelay is NOT used: in PD3's UE4SS setup it tries to hook EngineTick, which is disabled
-- ("[EngineTick] Tried to install hook but hooking is disabled"), so it never ran (F7 did nothing in that build).
-- ExecuteInGameThread runs the callback from the ProcessEvent hook, which is on and fires constantly.
function GT.start()
    local ms = math.floor(GT.TICK * 1000)
    log(string.format("game thread methods: ExecuteInGameThread=%s ProcessEventAvailable=%s EngineTickAvailable=%s",
        tostring(ExecuteInGameThread ~= nil), tostring(ProcessEventAvailable), tostring(EngineTickAvailable)))
    if not (ExecuteInGameThread and LoopAsync) then log("no ExecuteInGameThread/LoopAsync: UI only updates from hooks"); return end
    -- One request in flight at a time. The flag is cleared only AFTER the work is done: clearing it first let a
    -- second request be queued during a long menu build, the engine then ran it nested inside the first one, UE4SS
    -- lost it ("Ref was not function") and the flag stayed set forever = UI loop dead (no clicks, F7 no longer closed).
    -- Watchdog: a request that has not run after 1s is considered lost and a new one is queued.
    local queued, queuedAt, started, warned, lost = false, 0, os.clock(), false, 0
    local method = (EGameThreadMethod and EGameThreadMethod.ProcessEvent) or nil
    LoopAsync(ms, function()
        local now = os.clock()
        if GT._running then return false end   -- game thread is busy with our own work: never queue into that
        if queued and now - queuedAt > 1.0 then
            lost = lost + 1
            if lost <= 3 then log("game-thread request lost, queueing a new one") end
            queued = false
        end
        if not queued then
            queued, queuedAt = true, now
            local function task()   -- fresh closure per request: never hand UE4SS the same function ref twice
                run("ExecuteInGameThread")
                queued = false
            end
            local ok, err
            if method ~= nil then ok, err = pcall(ExecuteInGameThread, task, method) else ok, err = pcall(ExecuteInGameThread, task) end
            if not ok then queued = false; if not warned then warned = true; log("ExecuteInGameThread failed: " .. tostring(err)) end end
        end
        if not GT.seen.ExecuteInGameThread and not GT.warnedSilent and now - started > 15 then
            GT.warnedSilent = true
            log("WARNING: game thread not reached after 15s - the UI will only update when a game hook fires")
        end
        return false
    end)
end

return GT
