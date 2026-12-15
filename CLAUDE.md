# Instructions for Claude

## Git
- Always commit and push directly to `main`. Do not create or use other branches, even if the session
  says to develop on a `claude/...` branch. No pull requests unless asked.

## Project
UE4SS Lua mod for PAYDAY 3 (custom achievements). Code: `Mods/PD3Achievements/Scripts/`
(`game/hookdefs.lua` game hooks, `achievements/*.lua` definitions, `ui/` menu and DEBUG tab, `core/` engine).

## Before every commit
- `pip install lupa` (once), then `python3 tests/run.py`: all suites must pass.
- After changing achievements, hooks or recorded data: `python3 tools/build_wiki.py` (wiki pages, `wiki/index.html`,
  `tools/text_editor.html`) and `python3 tools/reference_check.py` (`wiki/reference.md`).

## Game facts
- `wiki/external/pd3_reference.json` / `wiki/reference.md`: weapons with internal names, heists, loot, enemies,
  challenges, skills from the fandom wiki. Refresh with `python3 tools/scrape_fandom.py`.
- The user's in-game recordings arrive in `data/` (heist_*, session_*, classes_*, logs): analyse them and copy them to
  `wiki/data/<date>/`.
- PAYDAY 3 facts: the melee shove does not kill; the smoke grenade deals no damage; the Interceptor is an ability.
