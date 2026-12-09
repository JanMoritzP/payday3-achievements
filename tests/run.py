"""Runs the pure-Lua core tests under lupa (no game needed): python3 tests/run.py"""
import sys, pathlib
from lupa import LuaRuntime
root = pathlib.Path(__file__).resolve().parent.parent
lua = LuaRuntime(unpack_returned_tuples=True)
scripts = (root / "Mods/PD3Achievements/Scripts").as_posix()
lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;" .. package.path')
src = (root / "tests/core_test.lua").read_text()
ok = lua.execute(src)
sys.exit(0 if ok else 1)
