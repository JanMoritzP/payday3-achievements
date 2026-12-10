"""Builds tools/text_editor.html (the achievement name/description editor) from the achievement definitions:
    python3 tools/build_editor.py
Re-run after adding or changing achievements (tests/run.py fails while the page is out of date)."""
import json, pathlib, sys
from lupa import LuaRuntime

root = pathlib.Path(__file__).resolve().parent.parent
TEMPLATE = root / "tools/text_editor.template.html"
OUT = root / "tools/text_editor.html"

def achievements():
    scripts = (root / "Mods/PD3Achievements/Scripts").as_posix()
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;" .. package.path')
    rows = lua.execute('''
      local Core = require("core")
      Core.Registry.reset()
      Core.init{ definitions = { (require("achievements.combat")), (require("achievements.heists")), (require("achievements.loot")),
          (require("achievements.weapons")), (require("achievements.throwables")), (require("achievements.tasks")), (require("achievements.modifiers")) } }
      local out = {}
      for _, d in ipairs(Core.Registry.list()) do
          out[#out + 1] = { id = d.id, name = d.name or d.id, description = d.description or "", category = d.category,
                            goal = d.goal, unit = d.unit or "", event = d.event, hidden = d.hidden and true or false }
      end
      return out
    ''')
    keys = ["id", "name", "description", "category", "goal", "unit", "event", "hidden"]
    return [{k: (rows[i][k] if not isinstance(rows[i][k], float) or not rows[i][k].is_integer() else int(rows[i][k])) for k in keys}
            for i in range(1, len(rows) + 1)]

def render():
    data = json.dumps(achievements(), ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
    return TEMPLATE.read_text(encoding="utf-8").replace("/*DATA*/[]", data).replace("/*BUILT*/", f"{data.count('\"id\"')} achievements")

if __name__ == "__main__":
    html = render()
    if "--check" in sys.argv:
        ok = OUT.exists() and OUT.read_text(encoding="utf-8") == html
        print("text editor up to date" if ok else "tools/text_editor.html is OUT OF DATE: run python3 tools/build_editor.py")
        sys.exit(0 if ok else 1)
    OUT.write_text(html, encoding="utf-8")
    print(f"wrote {OUT.relative_to(root)}")
