# PD3 Achievements (UE4SS mod)

Custom achievement menu for Payday 3. See [PLAN.md](PLAN.md).

**Status:** skeleton. Core logic works and is tested; game hooks and UMG widgets are TODO and need in-game work.

Install (once finished): put `Mods/PD3Achievements` into `<PD3>/PAYDAY3/Binaries/Win64/ue4ss/Mods/` and add the line `PD3Achievements : 1` to `ue4ss/Mods/mods.txt` (no `enabled.txt`: UE4SS loads those even when mods.txt says 0).
Keys (F10 is taken by UE4SS's console mod): F7 menu (currently prints to the UE4SS console), F8 tracked panel, F9 fake kill (debug).
Add achievements in `Scripts/achievements/*.lua` and register them in `main.lua`.
Other mods can add achievements: see [EXTENSIONS.md](EXTENSIONS.md).
Tests: `pip install lupa && python3 tests/run.py`.

## Phase 2: finding the real game hooks (needs the game)
No Payday 3 function names are verified yet, so `game/hookdefs.lua` has no candidates. In game (offline):
1. **F2** writes `discovery.txt`: functions matching kill/heist/loot keywords.
2. **F4** writes `classes.txt` (all functions of player/mission/weapon classes).
3. **F3** starts a trace (curated probe list in `hookdefs.lua` + keyword matches, records the arguments of the first calls), do the action (kill, finish a heist, secure loot), **F3** again writes `trace.txt` (what fired, how often).
3. Put the right paths + an `extract` function in `hookdefs.lua`; **F6** shows which events are OK/UNMAPPED.
Send me `discovery.txt` / `trace.txt` and I'll write the entries.
