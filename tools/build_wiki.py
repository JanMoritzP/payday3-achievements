"""Builds the Markdown wiki in wiki/ from wiki/data/ (copies of the mod's data/ folder, or single collected.lua files). No game needed:
    python3 tools/build_wiki.py
Pages are generated: change game/events.lua, game/hookdefs.lua or the achievements instead of the .md files."""
import pathlib, shutil
from lupa import LuaRuntime

root = pathlib.Path(__file__).resolve().parent.parent
scripts = (root / "Mods/PD3Achievements/Scripts").as_posix()
out = root / "wiki"
lua = LuaRuntime(unpack_returned_tuples=True)
lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;{(root / "tools").as_posix()}/?.lua;" .. package.path')
# the same achievements main.lua loads (event usage counts)
lua.execute('''
local Core = require("core")
Core.init{ definitions = { (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")),
    (require("achievements.weapons")), (require("achievements.throwables")), (require("achievements.tasks")), (require("achievements.modifiers")) } }
''')
W = lua.eval('(require("wiki"))')
snaps = lua.table()
def pick(folder_files):
    """One folder = one install. Session files add up without overlap. heist_*.lua and the merged collected.lua hold
    the same data again, so they are used only when a folder has no session files (heist files first)."""
    usable = [f for f in folder_files if not f.name.endswith(".2.lua") and f.name != "state.lua" and f.name != "save.lua"
              and f.name != "hooks_seen.lua"]
    sessions = [f for f in usable if f.name.startswith("session_")]
    heists = [f for f in usable if f.name.startswith("heist_")]
    return sessions or heists or [f for f in usable if f not in heists]
by_folder = {}
for f in sorted((out / "data").rglob("*.lua")):
    by_folder.setdefault(f.parent, []).append(f)
files = [f for folder in sorted(by_folder) for f in pick(by_folder[folder])]
for f in files:
    t = W.load(f.as_posix())
    if t is None:
        print(f"skipped {f.relative_to(out)}: not a readable collected / session file")
        continue
    snaps[len(snaps) + 1] = t
shutil.rmtree(out / "functions", ignore_errors=True)
written = []
def write(rel, text):
    p = out / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8")
    written.append(rel)
W.build(snaps, write)
print(f"wiki: {len(files)} data file(s) -> {len(written)} pages in {out.relative_to(root)}/")
