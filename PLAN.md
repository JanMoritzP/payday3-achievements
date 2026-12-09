# PD3 Achievements Mod — Plan

Goal: a custom achievement menu for Payday 3 where I can add my own achievements; up to **3 tracked**
achievements shown in the **tab menu**; **all** achievements collect progress, tracked or not.

## Tech choice
Payday 3 is Unreal Engine 5. Using **UE4SS** (Lua mods): no recompiling, hot reload, can hook UFunctions,
create widgets, and bind keys. Alternative (Blueprint/pak mod) is kept open for the menu UI only (Phase 3, route A).
Risk: game updates change class/function names; Payday 3 anti-cheat/online features — test **offline only**, and
don't use this for online play without checking Starbreeze's mod policy.

## Architecture
```
game/hooks.lua   game-specific: UE hooks -> Events.emit("enemy.killed", {...})   [only layer that knows PD3]
core/events      pub/sub
core/registry    static achievement definitions (id, goal, event, filter, amount, mode)
core/progress    ALL achievements listen to events and accrue progress (tracking irrelevant)
core/tracker     max 3 tracked ids; completed ones auto-untrack
core/storage     save/load progress + tracked ids (save.lua)
ui/viewmodel     pure data for menu & HUD (testable)
ui/menu, ui/hud  UMG renderers (skeleton)
achievements/*   custom achievement definitions (data only)
```
Core is plain Lua and unit-tested outside the game (`python3 tests/run.py`, uses `lupa`).

## Dependencies between achievements
- `requires = {ids}`: chain/tier. Locked until all prerequisites are completed. Default: a locked achievement
  collects nothing (tier II = "100 more"). `progressWhileLocked = true`: banks progress (capped at goal) and
  completes the moment it unlocks (cumulative tier).
- `excludes = {ids}`: mutually exclusive (symmetric). First to complete permanently blocks the others; blocked
  state propagates to anything that requires a blocked achievement.
- Status (`completed | blocked | locked | active`) is derived from completions, never saved separately.
- An event is evaluated against statuses from *before* it was applied, so the event that finishes a prerequisite
  doesn't count toward its dependents (independent of definition order).
- Definitions are validated at startup (unknown ids, self-reference, requires cycles, requires+excludes conflict).
- Locked achievements can be tracked; blocked/completed cannot, and are dropped from the tracker automatically.
- Events `achievement.completed/unlocked/blocked/progress` are emitted, so achievements can listen to them (meta achievements).

## Phases
1. **Core (DONE)** — registry, progress, tracker, persistence, view-models, tests, example achievements.
2. **Discover game hooks (TOOLING DONE, in-game session pending)** — hook framework, F10 scan / F11 trace tools, retry-while-loading resolver, derived kill streak are implemented and unit-tested with a fake UE API. Real paths still need ONE in-game session (workflow in `game/hookdefs.lua`). Original scope: — install UE4SS (experimental-latest), enable console + object dump/Live View.
   Find classes/functions for: enemy death (+headshot flag, enemy type), heist start/complete/fail, loot secured/value,
   downs/revives, weapon usage, mask/skill info as needed. Fill `game/hooks.lua`; verify with the F9 simulate key first, then real events.
   Decide how to attribute events to the *local player* only (check owning controller).
3. **Menu UI** (progress-bar layout + widget backend written, UNVERIFIED in game; click/input handling still TODO) — hook into main menu / pause menu to add an "Achievements" entry (or fallback hotkey F7, already bound).
   Render category list, progress bars, track/untrack button, filters. Choose route A (pak widget) vs B (Lua-built widgets).
   Handle input mode/cursor and ESC to close.
4. **Tab-menu HUD** (tracked panel with bars + progress popups written; hooking the real tab menu open/close still TODO; F8 toggles it meanwhile) — find the tab/objectives widget (or its open/close function), attach a panel under it showing the
   tracked list (name, bar, n/goal). Fallback: own overlay widget shown while Tab held.
5. **Polish** — unlock toast, per-profile save (Steam ID), achievement categories/hidden/tiers, reset/debug commands,
   handle save corruption, rate-limited saving on heist end, localisation.
6. **Distribution** — package `Mods/PD3Achievements`, README install steps, version/compat notes, test on game updates.

## Known unknowns
- Exact PD3 class/function names (Phase 2). All hook paths in the repo are placeholders.
- Whether the tab menu is UMG we can extend or needs an overlay.
- Online/host-client event availability (clients may not see all kills).

## Progress bars (UI rules)
- Every achievement with goal > 1 gets a bar (menu + HUD); single-step ones show Completed/Incomplete instead.
- Text: `37 / 100 kills`, money as `$150,000 / $500,000`, HUD uses compact numbers (`$150k / $500k`). Fields: `format` (number|money|duration), `unit`.
- Bar colour by state: active blue, completed gold, locked grey, blocked red.
- In-game popups (`ui/toast.lua`): tracked achievements pop on every change (max 1/s), untracked ones only at 25/50/75 %, completion always.
- Rendering is backend-independent (`ui/render.lua`); `ui/umg.lua` is the UE4SS widget backend, `USE_WIDGETS=false` in main.lua falls back to console.
