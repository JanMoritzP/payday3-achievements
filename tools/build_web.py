"""Builds the two web pages from the compiled React shells (web/dist/*.html) plus data from the mod:
    tools/text_editor.html   achievement name / description editor (writes texts.lua)
    wiki/index.html          the modding wiki (events, game functions, heists, lookups; drop data/ files on it)
Run:  python3 tools/build_web.py            (after changing achievements, events, hookdefs or wiki/data/)
      python3 tools/build_web.py --check    (tests: fails when a page is out of date)
The React source is in web/src; after changing it: cd web && npm install && npm run build (then run this again).
No game needed. Both pages are single files that work offline (double-click)."""
import json, pathlib, sys
from lupa import LuaRuntime

root = pathlib.Path(__file__).resolve().parent.parent
SHELLS = root / "web/dist"
OUTPUTS = {"editor": root / "tools/text_editor.html", "wiki": root / "wiki/index.html"}
PLACEHOLDER = '<script id="pd3-data" type="application/json">__PD3_DATA__</script>'
DEFINITIONS = '''{ (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")),
    (require("achievements.weapons")), (require("achievements.throwables")), (require("achievements.tasks")),
    (require("achievements.modifiers")), (require("achievements.stats")) }'''

def lua_runtime():
    """Lua with the mod's scripts + tools on the path and the same achievements main.lua loads."""
    lua = LuaRuntime(unpack_returned_tuples=True)
    scripts = (root / "Mods/PD3Achievements/Scripts").as_posix()
    lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;{(root / "tools").as_posix()}/?.lua;" .. package.path')
    lua.execute(f'local Core = require("core"); Core.Registry.reset(); Core.init{{ definitions = {DEFINITIONS} }}')
    return lua

def pick(folder_files):
    """One folder = one install. Session files add up without overlap. heist_*.lua and the merged collected.lua hold
    the same data again, so they are used only when a folder has no session files (heist files first)."""
    usable = [f for f in folder_files if not f.name.endswith(".2.lua") and f.name not in ("state.lua", "save.lua", "hooks_seen.lua", "texts.lua")]
    sessions = [f for f in usable if f.name.startswith("session_")]
    heists = [f for f in usable if f.name.startswith("heist_")]
    return sessions or heists or usable

def data_files():
    by_folder = {}
    for f in sorted((root / "wiki/data").rglob("*.lua")):
        by_folder.setdefault(f.parent, []).append(f)
    return [f for folder in sorted(by_folder) for f in pick(by_folder[folder])]

def load_snapshots(lua):
    W = lua.eval('(require("wiki"))')
    snaps, files = lua.table(), []
    for f in data_files():
        t = W.load(f.as_posix())
        if t is None:
            print(f"skipped {f.relative_to(root)}: not a readable collected / session file")
            continue
        snaps[len(snaps) + 1] = t
        files.append(f)
    return W, snaps, files

def text_lists():
    """classes_<heist>.txt (newest per heist) and the newest functions_<time>.txt from wiki/data/."""
    def lines(f):
        return [l.strip() for l in f.read_text(encoding="utf-8", errors="replace").splitlines() if l.strip() and not l.startswith("--")]
    classes, newest = {}, None
    for f in sorted((root / "wiki/data").rglob("classes_*.txt"), key=lambda f: f.stat().st_mtime):
        classes[f.stem[len("classes_"):]] = lines(f)
    for f in sorted((root / "wiki/data").rglob("functions_*.txt"), key=lambda f: f.name):
        if newest is None or f.name > newest.name:
            newest = f
    return classes, (lines(newest) if newest else [])

def topy(v):
    """Lua value -> JSON-able Python (tables with keys 1..n become lists)."""
    if hasattr(v, "items") and not isinstance(v, (str, bytes, dict)):
        items = list(v.items())
        keys = [k for k, _ in items]
        if keys and all(isinstance(k, int) for k in keys) and sorted(keys) == list(range(1, len(keys) + 1)):
            return [topy(x) for _, x in sorted(items, key=lambda kv: kv[0])]
        return {str(k): topy(x) for k, x in sorted(items, key=lambda kv: str(kv[0]))}
    if isinstance(v, float) and v.is_integer() and abs(v) < 1e15:
        return int(v)
    if isinstance(v, (bytes, bytearray)):
        return v.decode("utf-8", "replace")
    return v

def payloads():
    lua = lua_runtime()
    X = lua.eval('(require("webdata"))')
    achievements = topy(X.achievements())
    W, snaps, files = load_snapshots(lua)
    merged = topy(W.merge(snaps))
    merged.setdefault("meta", {})["files"] = len(files)
    merged["classes"], merged["allFunctions"] = text_lists()
    return {
        "editor": {"achievements": achievements},
        "wiki": {"achievements": achievements, "reference": topy(X.reference()), "collected": merged},
    }

def render(name, payload):
    shell = SHELLS / f"{name}.html"
    if not shell.exists():
        sys.exit(f"{shell.relative_to(root)} is missing: cd web && npm install && npm run build")
    text = shell.read_text(encoding="utf-8")
    if PLACEHOLDER not in text:
        sys.exit(f"{shell.relative_to(root)} has no {PLACEHOLDER} placeholder")
    data = json.dumps(payload, ensure_ascii=False, separators=(",", ":"), sort_keys=True)
    data = data.replace("<", "\\u003c")   # never closes the <script> it lives in
    return text.replace(PLACEHOLDER, PLACEHOLDER.replace("__PD3_DATA__", data), 1)

def main(check=False):
    ok = True
    for name, payload in payloads().items():
        html, out = render(name, payload), OUTPUTS[name]
        if check:
            same = out.exists() and out.read_text(encoding="utf-8") == html
            ok = ok and same
            if not same:
                print(f"{out.relative_to(root)} is OUT OF DATE: run python3 tools/build_web.py")
        else:
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_text(html, encoding="utf-8")
            print(f"wrote {out.relative_to(root)} ({len(html) // 1024} KB)")
    if check and ok:
        print("web pages up to date")
    return ok

if __name__ == "__main__":
    sys.exit(0 if main("--check" in sys.argv) else 1)
