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

**DEBUG tab (F7 menu, last tab):** what game data is collected and what is still missing (events, payload fields,
function arguments, heist map folders, difficulty indices, bag types, weapons, interaction kinds), each with what to
do in-game to collect it. The filter button switches to "in progress" (= still missing) or "completed" (= collected).
Everything is saved to `collected.lua` (signatures, arguments per heist, mission timelines): send that file.

**Wiki ([wiki/](wiki/README.md)):** generated from `collected.lua` snapshots in `wiki/data/` plus `game/events.lua`:
events and their payloads, every game function seen (signature, where, samples), per-heist pages (bag types,
heist-only functions, mission timeline) and lookups. Rebuild with `python3 tools/build_wiki.py`. **F10** starts/stops the catalogue recorder: it hooks every
game network event / notification (`Multicast_`, `Client_`, `OnRep_`, `BP_On`) and lists all that fired, rarest first
(DEBUG > Catalogue, also `catalog.txt`). It hooks a lot of functions; if the game stutters or crashes, leave it off.
Send me `discovery.txt` / `trace.txt` and I'll write the entries.

## Achievement ideas

[ACHIEVEMENT_IDEAS.md](ACHIEVEMENT_IDEAS.md): every idea checked against the existing achievements and rated for
feasibility (added / unverified / waiting for data / needs an F10 recording / not feasible).

## Renaming achievements (text editor)

Open **`tools/text_editor.html`** in a browser (double-click; works offline). Edit names and descriptions, then
**Export texts.lua** and put it into `ue4ss/Mods/PD3Achievements/` next to `save.lua`; the mod applies it on start
(also to achievements from other mods, by id, e.g. `mymod/boss_5`). Only changed texts are written; a missing or
empty entry keeps the default.

- Edits are kept in the browser automatically; **Import** (or drag & drop) loads an existing `texts.lua`.
- Search (`/`), categories, **Edited** and **Warnings** views; live preview of the in-game tile with clipping;
  warnings for texts the menu cuts off, duplicate names on the same page and characters the game font may lack.
- `Enter` name → description → next, `Alt+↑/↓` move, `Esc` revert field, `Ctrl+H` find & replace (in the current
  view, undoable), `Ctrl+Z / Ctrl+Y` undo / redo, `Ctrl+S` export, per-field "↺ default".
- After adding or changing achievements run `python3 tools/build_editor.py` (the tests fail while the page is stale).
