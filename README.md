# PD3 Achievements (UE4SS mod)

Custom achievement menu for Payday 3. See [PLAN.md](PLAN.md).

**Status:** skeleton. Core logic works and is tested; game hooks and UMG widgets are TODO and need in-game work.

Install (once finished): put `Mods/PD3Achievements` into `<PD3>/PAYDAY3/Binaries/Win64/ue4ss/Mods/` and add the line `PD3Achievements : 1` to `ue4ss/Mods/mods.txt` (no `enabled.txt`: UE4SS loads those even when mods.txt says 0).
Keys (F10 is taken by UE4SS's console mod): F7 menu, F8 tracked panel, F9 fake kill (debug).
F7/F8 are registered first thing at load (the log says `key binds: F7 menu ok`); if UE4SS loses the key bind
(seen after Ctrl+R hot reloads) the mod also polls F7 through the game's own PlayerController, so the menu still opens.
After a Ctrl+R mid-heist the run is marked partial: kills and loot still count, "without X" achievements do not.
Add achievements in `Scripts/achievements/*.lua` and register them in `main.lua`.
Other mods can add achievements: see [EXTENSIONS.md](EXTENSIONS.md).
Tests: `pip install lupa && python3 tests/run.py`.
Game facts from the fandom wiki (weapons with internal names, heists, loot values, enemies, challenges, skills):
`python3 tools/scrape_fandom.py` downloads them to `wiki/external/`, `python3 tools/reference_check.py` writes
[wiki/reference.md](wiki/reference.md) and checks the mod's lists against them (also part of the tests).

## Phase 2: finding the real game hooks (needs the game)
No Payday 3 function names are verified yet, so `game/hookdefs.lua` has no candidates. In game (offline):
1. **F2** writes `data/discovery_<time>.txt`: functions matching kill/heist/loot keywords.
2. **F4** writes `data/classdump_<time>.txt` (all functions of player/mission/weapon classes).
3. **F3** starts a trace (curated probe list in `hookdefs.lua` + keyword matches, records the arguments of the first calls), do the action (kill, finish a heist, secure loot), **F3** again writes `data/trace_<time>.txt` (what fired, how often).
3. Put the right paths + an `extract` function in `hookdefs.lua`; **F6** shows which events are OK/UNMAPPED.

## Data collection (automatic, no keys)
Just play. Recording starts by itself when a heist starts and stops when you leave it; menus are not recorded.
Everything goes to `Mods/PD3Achievements/data/` (the folder ships with the mod and must exist):

| File | What |
| --- | --- |
| `heist_<heist>_<date>_<time>.lua` | one heist played: everything that happened in it, mission timeline, result (completed / left), duration |
| `session_<date>_<time>.lua` | what one game session recorded: events, game functions (signature, arguments, per heist), mission timelines |
| `log_<date>_<time>.txt` | every `[PD3Ach]` log line of that session (UE4SS.log is replaced at each start) |
| `functions_<date>_<time>.txt` | every game function; written only when the game changed (update) |
| `classes_<heist>.txt` | blueprint classes a heist loads; written once per heist |
| `collected.lua` | everything so far, merged (the DEBUG tab reads it) |
| `state.lua` | crash protection of the automatic recording |
| `*.2.lua` | second copy of a file, used when the first is damaged |

Nothing is overwritten: session files carry the session's start time. **To share: zip and send the whole `data/` folder.**
Account ids and e-mail addresses are removed; player names may appear in samples.

**Automatic catalogue:** about 15 s after the game starts (still in the menu, so it is ready before you load a heist) the mod hooks every game network event / notification
(`Multicast_`, `Client_`, `OnRep_`, `BP_On` in `/Script/Starbreeze`), in batches of 40, one per second.
Stability: saves run on the game thread (session file every minute, merged file every 5 minutes, plus at mission end and
before every level load); each file is written twice. Before a batch is hooked it is noted in `state.lua`; if the game
dies during hooking, the next start tries those functions one by one, last, and a function that kills the game on its
own is never hooked again. After 3 such starts in a row automatic recording turns itself off. Functions with more than
3000 calls in a session are ignored and skipped from then on. Outside heists the hooks stay silent. **Ctrl+F10** pauses / resumes (or starts it by hand when it
turned itself off; plain F10 is the UE4SS console). Expect a short hitch when the game starts and when a heist first loads (object scan).

**DEBUG tab (F7 menu, last tab):** what game data is collected and what is still missing (events, payload fields,
function arguments, heist map folders, difficulty indices, bag types, weapons, interaction kinds), each with what to
do in-game to collect it. The filter button switches to "in progress" (= still missing) or "completed" (= collected).
DEBUG > Catalogue lists every function the recorder saw, rarest first.

**Wiki:** open **`wiki/index.html`** (double-click, works offline): events and their payloads, every game function
seen (signature, where, argument samples), per heist (bag types, heist-only functions, blueprint classes, mission
timelines), lookups, achievements and the full game function list, all searchable (`/`). **Load data folder** (or drop
`Mods/PD3Achievements/data` on the page) shows your own recordings straight away; nothing is uploaded. The built-in data
comes from copies of `data/` folders in `wiki/data/`: `python3 tools/build_wiki.py` rebuilds it, plus Markdown pages in
[wiki/](wiki/README.md) for reading on GitHub.
The debug keys still work and write timestamped files to `data/` too (F2 discovery, F3 trace, F4 classes, Ctrl+1/2/3).

## Achievement ideas

[ACHIEVEMENT_IDEAS.md](ACHIEVEMENT_IDEAS.md): every idea checked against the existing achievements and rated for
feasibility (added / unverified / waiting for data / needs a recording / not feasible).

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
- After adding or changing achievements run `python3 tools/build_web.py` (the tests fail while the page is stale).

## Web pages (source)

Both pages are a small React + TypeScript app in `web/` (`src/editor`, `src/wiki`, shared Lua-file parser in
`src/shared/lua.ts`), compiled into single HTML files that work offline. The compiled shells (`web/dist/*.html`) are
committed, so only changing the app needs Node: `cd web && npm install && npm run build`, then
`python3 tools/build_web.py` fills in the data (achievements, event reference, `wiki/data/`). `npm test` runs the
unit tests (also run by `tests/run.py` when `web/node_modules` exists).
