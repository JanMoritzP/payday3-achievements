"""Builds the Markdown wiki in wiki/ from wiki/data/*.lua (copies of collected.lua). No game needed:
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
files = sorted((out / "data").glob("*.lua"))
for i, f in enumerate(files, 1):
    t = W.load(f.as_posix())
    if t is None:
        print(f"skipped {f.name}: not a readable collected.lua")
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
