# Wiki data

What the mod collected in the game, as input for `python3 tools/build_wiki.py` (which writes the pages one folder up).

Easiest: copy the whole `Mods/PD3Achievements/data/` folder of an install here as a subfolder (e.g. `wiki/data/install1/`).
Per folder the builder uses the `session_*.lua` files (one per game session; they add up without counting anything
twice) and ignores the per-heist `heist_*.lua` files (same data again, split by heist), the merged `collected.lua`, backup copies (`*.2.lua`) and `state.lua`. A folder without session files
(older versions of the mod) uses its `collected.lua` instead. Copying the folder again later is fine: session files keep
their names, so nothing is counted twice; never put the same session file in two folders.

Account ids, platform ids and e-mail addresses are redacted when collected and again when the wiki is built; check
samples for player names before committing.
