# PD3 Achievements (UE4SS mod)

Custom achievement menu for Payday 3. See [PLAN.md](PLAN.md).

**Status:** skeleton. Core logic works and is tested; game hooks and UMG widgets are TODO and need in-game work.

Install (once finished): put `Mods/PD3Achievements` into `<PD3>/PAYDAY3/Binaries/Win64/ue4ss/Mods/`.
Keys: F7 menu (currently prints to the UE4SS console), F8 tracked panel, F9 fake kill (debug).
Add achievements in `Scripts/achievements/*.lua` and register them in `main.lua`.
Other mods can add achievements: see [EXTENSIONS.md](EXTENSIONS.md).
Tests: `pip install lupa && python3 tests/run.py`.

## Phase 2: finding the real game hooks (needs the game)
No Payday 3 function names are verified yet, so `game/hookdefs.lua` has no candidates. In game (offline):
1. **F10** writes `discovery.txt`: functions matching kill/heist/loot keywords.
2. **F11** starts a trace, do the action (kill, finish a heist, secure loot), **F11** again writes `trace.txt` (what fired, how often).
3. Put the right paths + an `extract` function in `hookdefs.lua`; **F6** shows which events are OK/UNMAPPED.
Send me `discovery.txt` / `trace.txt` and I'll write the entries.
