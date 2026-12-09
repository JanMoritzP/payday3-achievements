# PD3 Achievements (UE4SS mod)

Custom achievement menu for Payday 3. See [PLAN.md](PLAN.md).

**Status:** skeleton. Core logic works and is tested; game hooks and UMG widgets are TODO and need in-game work.

Install (once finished): put `Mods/PD3Achievements` into `<PD3>/PAYDAY3/Binaries/Win64/ue4ss/Mods/`.
Keys: F7 menu (currently prints to the UE4SS console), F8 tracked panel, F9 fake kill (debug).
Add achievements in `Scripts/achievements/*.lua` and register them in `main.lua`.
Tests: `pip install lupa && python3 tests/run.py`.
