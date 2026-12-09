"""Runs the pure-Lua core tests under lupa (no game needed): python3 tests/run.py"""
import sys, pathlib
from lupa import LuaRuntime
root = pathlib.Path(__file__).resolve().parent.parent
lua = LuaRuntime(unpack_returned_tuples=True)
scripts = (root / "Mods/PD3Achievements/Scripts").as_posix()
lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;" .. package.path')
ok = True
for t in ("core_test", "hooks_test", "content_test"):
    ok = bool(lua.execute((root / f"tests/{t}.lua").read_text())) and ok
sys.exit(0 if ok else 1)
