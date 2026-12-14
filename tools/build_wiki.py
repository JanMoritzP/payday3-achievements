"""Builds the wiki from wiki/data/ (copies of the mod's data/ folder, or single collected.lua files). No game needed:
    python3 tools/build_wiki.py
Writes the Markdown pages in wiki/ (readable on GitHub) and the interactive wiki/index.html (tools/build_web.py).
Pages are generated: change game/events.lua, game/hookdefs.lua or the achievements instead of the .md files."""
import pathlib, shutil, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import build_web

root = build_web.root
out = root / "wiki"
lua = build_web.lua_runtime()
W, snaps, files = build_web.load_snapshots(lua)
shutil.rmtree(out / "functions", ignore_errors=True)
written = []
def write(rel, text):
    p = out / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8")
    written.append(rel)
W.build(snaps, write)
print(f"wiki: {len(files)} data file(s) -> {len(written)} pages in {out.relative_to(root)}/")
build_web.main()
