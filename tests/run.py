"""Runs the pure-Lua core tests under lupa (no game needed): python3 tests/run.py"""
import sys, pathlib
from lupa import LuaRuntime
root = pathlib.Path(__file__).resolve().parent.parent
lua = LuaRuntime(unpack_returned_tuples=True)
scripts = (root / "Mods/PD3Achievements/Scripts").as_posix()
lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;{(root / "tools").as_posix()}/?.lua;" .. package.path')
lua.globals().ROOT = root.as_posix()
ok = True
for t in ("core_test", "hooks_test", "content_test", "ext_test", "ui_test", "wiki_test", "data_test"):
    ok = bool(lua.execute((root / f"tests/{t}.lua").read_text())) and ok
# the text editor embeds the achievement list: it must be rebuilt when achievements change
import subprocess
ok = subprocess.run([sys.executable, str(root / "tools/build_editor.py"), "--check"]).returncode == 0 and ok
sys.exit(0 if ok else 1)
