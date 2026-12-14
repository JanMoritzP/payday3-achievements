"""Runs the pure-Lua core tests under lupa (no game needed): python3 tests/run.py"""
import sys, pathlib
from lupa import LuaRuntime
root = pathlib.Path(__file__).resolve().parent.parent
lua = LuaRuntime(unpack_returned_tuples=True)
scripts = (root / "Mods/PD3Achievements/Scripts").as_posix()
lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;{(root / "tools").as_posix()}/?.lua;" .. package.path')
lua.globals().ROOT = root.as_posix()
ok = True
for t in ("core_test", "hooks_test", "hookdefs_test", "content_test", "ext_test", "ui_test", "wiki_test", "data_test"):
    ok = bool(lua.execute((root / f"tests/{t}.lua").read_text())) and ok
# the text editor and the wiki page embed the achievement list: they must be rebuilt when achievements change
import subprocess, shutil
# the mod's weapon / heist / enemy / throwable lists against the fandom wiki facts (tools/scrape_fandom.py)
ok = subprocess.run([sys.executable, str(root / "tools/reference_check.py"), "--check"]).returncode == 0 and ok
ok = subprocess.run([sys.executable, str(root / "tools/build_web.py"), "--check"]).returncode == 0 and ok
# web app unit tests (lua parser, texts.lua, undo, wiki merge): only when the web tools are installed (cd web && npm install)
if (root / "web/node_modules").exists() and shutil.which("npx"):
    ok = subprocess.run("npx vitest run --reporter=dot", shell=True, cwd=root / "web").returncode == 0 and ok
else:
    print("web tests skipped (cd web && npm install)")
sys.exit(0 if ok else 1)
