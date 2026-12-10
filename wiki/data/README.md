# Wiki data

Copies of `Mods/PD3Achievements/collected.lua`, one file per install (e.g. `install1.lua`). Each file is already
cumulative across that install's sessions: replace it with the newer copy, never add the same install twice.
`python3 tools/build_wiki.py` merges them into the pages one folder up. Account ids, platform ids and e-mail
addresses are redacted when collected and again when the wiki is built; check samples for player names before committing.
