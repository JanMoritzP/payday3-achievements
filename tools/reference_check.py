"""Checks the mod's game lists against the fandom wiki facts (wiki/external/pd3_reference.json, tools/scrape_fandom.py)
and writes wiki/reference.md (the facts as tables + the check result).

    python3 tools/reference_check.py           write wiki/reference.md, exit 1 on a mismatch
    python3 tools/reference_check.py --check   only check (tests/run.py)

Mismatches (fail): a wiki weapon / Overkill weapon / heist / special enemy missing in the mod, or a mod weapon that is
not on the wiki. Notes (no fail): internal names the game classes spell differently, unreleased items."""
import json, pathlib, re, sys
from lupa import LuaRuntime

ROOT = pathlib.Path(__file__).resolve().parent.parent
REF = ROOT / "wiki/external/pd3_reference.json"
# wiki items the mod deliberately leaves out
NOT_WEAPONS = {"interceptor": "stealth ability (internal name Operator): cannot kill"}
UNRELEASED = {"atlantis s90": "wiki: 'upcoming', no internal name yet"}

def norm(s):
    return re.sub(r"[^a-z0-9]", "", (s or "").lower().replace("dual ", ""))

def lua_lists():
    lua = LuaRuntime(unpack_returned_tuples=True)
    scripts = (ROOT / "Mods/PD3Achievements/Scripts").as_posix()
    lua.execute(f'package.path = "{scripts}/?.lua;{scripts}/?/init.lua;" .. package.path')
    g = lua.execute
    W = g('return require("achievements.weapons").WEAPONS')
    T = g('local t = require("achievements.throwables"); return t.LETHAL, t.NONLETHAL')
    H = g('return require("achievements.heists").HEISTS')
    E = g('return require("achievements.combat").ENEMY_TYPES')
    HD = g('return (require("game.hookdefs"))')
    tolist = lambda t: [dict(x) for x in t.values()]
    weapons = tolist(W)
    throwables = tolist(T[0]) + [dict(x, nonlethal=True) for x in tolist(T[1])]
    heists = [dict(h, maps=list(h["maps"].values()) if h["maps"] else []) for h in tolist(H)]
    enemies = tolist(E)
    by_class = dict(HD.WEAPON_BY_CLASS.items())
    classify = HD.classify
    return weapons, throwables, heists, enemies, by_class, classify

def check(R):
    weapons, throwables, heists, enemies, by_class, classify = lua_lists()
    fails, notes = [], []
    mod_w = {norm(w["name"]): w for w in weapons}
    wiki_w = {norm(w["name"]): w for w in R["weapons"] + R["overkill"]}
    rows = []
    for w in R["weapons"] + R["overkill"]:
        n = norm(w["name"])
        if n in [norm(x) for x in NOT_WEAPONS]:
            rows.append((w, None, "not a weapon: " + NOT_WEAPONS[w["name"].lower()], []))
            continue
        m = mod_w.get(n)
        if not m:
            if w["name"].lower() in UNRELEASED:
                notes.append(f"{w['name']}: not in the mod ({UNRELEASED[w['name'].lower()]})")
                rows.append((w, None, "unreleased", []))
            else:
                fails.append(f"wiki weapon {w['name']} is missing in achievements/weapons.lua")
                rows.append((w, None, "MISSING", []))
            continue
        classes = sorted(c for c, i in by_class.items() if i == m["id"])
        wcat = "overkill" if w in R["overkill"] else w.get("cat")
        if wcat and m["cat"] != wcat:
            fails.append(f"{w['name']}: mod type {m['cat']}, wiki {wcat}")
        ints = [norm(x) for x in w.get("int_name", [])]
        status = "ok"
        if not classes:
            status = "no class seen yet"
        elif ints and not any(any(norm(c).endswith(i) for i in ints) for c in classes):
            status = "class name differs from wiki internal name"
            notes.append(f"{w['name']}: class {', '.join(classes)} vs wiki internal name {', '.join(w['int_name'])}")
        rows.append((w, m, status, classes))
    for n, m in mod_w.items():
        if n not in wiki_w:
            fails.append(f"mod weapon {m['name']} ({m['id']}) is not on the wiki weapon list")

    th_rows = []
    mod_t = {norm(t["name"]): t for t in throwables}
    for t in R.get("throwables", []):
        m = mod_t.get(norm(t["name"]))
        if not m:
            notes.append(f"throwable {t['name']}: no achievement" + ("" if t.get("lethal") else " (non-lethal)"))
        elif bool(m.get("nonlethal")) == bool(t.get("lethal")) and t["name"] != "Shock Grenade":
            fails.append(f"throwable {t['name']}: mod {'non-lethal' if m.get('nonlethal') else 'lethal'}, wiki damage {t.get('damage')}")
        th_rows.append((t, m))

    he_rows = []
    mod_h = {norm(h["name"]): h for h in heists}
    for h in R["heists"]:
        if h["group"] == "Other":
            continue
        m = mod_h.get(norm(h["name"]))
        if not m:
            fails.append(f"wiki heist {h['name']} is missing in achievements/heists.lua")
            he_rows.append((h, None, []))
            continue
        maps = {norm(x) for x in m["maps"]}
        missing = [x for x in h["int_name"] if norm(x) not in maps]
        if missing:
            fails.append(f"{h['name']}: wiki internal map name(s) {', '.join(missing)} not in its maps list")
        he_rows.append((h, m, missing))

    en_rows = []
    keys = {e["key"]: e for e in enemies}
    for e in R["enemies"]:
        if not e["int_name"] or e["int_name"][0].startswith("cop_") or e["name"].startswith("Mason"):
            continue
        for i in e["int_name"]:
            kind, etype = classify("CH_" + i[:1].upper() + i[1:] + "_C") or (None, None)
            ok = etype in keys
            if not ok:
                notes.append(f"enemy {e['name']} (internal {i}): no kill ladder (classified as {etype})")
            en_rows.append((e, i, etype, ok))
    return fails, notes, rows, th_rows, he_rows, en_rows

def md(R, result):
    fails, notes, rows, th_rows, he_rows, en_rows = result
    esc = lambda s: str(s or "").replace("|", "\\|")
    L = ["# PAYDAY 3 reference (from the fandom wiki)", "",
         f"Generated by `tools/reference_check.py` from `wiki/external/pd3_reference.json` (scraped {R['scraped']} with "
         "`tools/scrape_fandom.py` from payday.fandom.com, CC BY-SA 3.0). The raw page text is in `wiki/external/fandom/pages/`.", "",
         "## Mod vs wiki", ""]
    L += ["**All lists match.**" if not fails else "**Mismatches:**"] + [f"- {f}" for f in fails] + [""]
    if notes:
        L += ["Notes:"] + [f"- {n}" for n in notes] + [""]
    L += ["## Weapons", "", "| Weapon | Type | Source | Wiki internal name | Game class (hookdefs.lua) | Mod id | Status |", "|---|---|---|---|---|---|---|"]
    for w, m, status, classes in rows:
        L.append(f"| {esc(w['name'])} | {w.get('cat') or 'overkill ' + w.get('kind', '')} | {w['source']} | {esc(', '.join(w.get('int_name', [])))} | "
                 f"{esc(', '.join(classes))} | {m['id'] if m else ''} | {status} |")
    L += ["", "## Throwables, deployables, tools", "", "| Item | Group | Damage | Mod |", "|---|---|---|---|"]
    for k in ("throwables", "deployables", "tools"):
        for t in R.get(k, []):
            m = next((m for tt, m in th_rows if tt is t), None) if k == "throwables" else None
            L.append(f"| {esc(t['name'])} | {k} | {esc(t.get('damage', ''))} | {'throwable_' + m['id'] if m else ''} |")
    L += ["", "## Heists", "", "| Heist | Group | Tactic | Wiki internal map names | Bag limit | Loot | Mod |", "|---|---|---|---|---|---|---|"]
    for h, m, missing in he_rows:
        L.append(f"| {esc(h['name'])} | {esc(h['group'])} | {h['tactic'] or ''} | {esc(', '.join(h['int_name']))} | {esc(h['bag_limit'])} | "
                 f"{esc(', '.join(h['loot']))} | {m['id'] if m else 'MISSING'} |")
    L += ["", "## Enemies", "", "| Enemy | Type | Internal name | Mod kill ladder |", "|---|---|---|---|"]
    for e in R["enemies"]:
        lad = [et for ee, i, et, ok in en_rows if ee is e and ok]
        L.append(f"| {esc(e['name'])} | {esc(e['type'])} | {esc(', '.join(e['int_name']))} | {'kill_' + lad[0] if lad else ''} |")
    L += ["", "## Loot values (Normal / Hard / Very Hard / Overkill)", "", "| Loot | Heist | Section | Values |", "|---|---|---|---|"]
    for l in R["loot"]:
        L.append(f"| {esc(l['item'])} | {esc(l['heist'])} | {esc(l['section'])} | {' / '.join(l['values'])} |")
    L += ["", "## Official achievements", "", "| Achievement | Description |", "|---|---|"]
    L += [f"| {esc(a['name'])} | {esc(a['description'])} |" for a in R["achievements"]]
    L += ["", "## Challenges (current; daily ones are ideas for mod achievements)", "", "| Section | Name | Description |", "|---|---|---|"]
    L += [f"| {esc(c['section'])} | {esc(c['name'])} | {esc(c['description'])} |" for c in R["challenges"]]
    L += ["", "## Legacy challenges (removed May 2024)", "", "| Name | Description |", "|---|---|"]
    L += [f"| {esc(c['name'])} | {esc(c['description'])} |" for c in R["legacy_challenges"]]
    L += ["", "## Risks and old modifiers", "", "| Name | Loud | Stealth |", "|---|---|---|"]
    L += [f"| {esc(r['name'])} | {esc(r['loud'])} | {esc(r['stealth'])} |" for r in R["risks"]]
    L += [f"| {esc(r['name'])} (old modifier) | {esc(r['description'])} | |" for r in R["modifiers"]]
    L += ["", "## Skills", "", "| Skill | Tree | Line | Basic | Ace |", "|---|---|---|---|---|"]
    L += [f"| {esc(s['name'])}{' (legacy)' if s.get('legacy') else ''} | {esc(s['tree'])} | {esc(s['line'])} | {esc(s['basic'])} | {esc(s['ace'])} |"
          for s in R["skills"]]
    return "\n".join(L) + "\n"

def main():
    R = json.loads(REF.read_text(encoding="utf-8"))
    result = check(R)
    fails, notes = result[0], result[1]
    text = md(R, result)
    out = ROOT / "wiki/reference.md"
    if "--check" in sys.argv:
        if out.read_text(encoding="utf-8") != text:
            print("wiki/reference.md is out of date: python3 tools/reference_check.py")
            fails = fails + ["reference.md out of date"]
    else:
        out.write_text(text, encoding="utf-8")
    for f in fails:
        print("REFERENCE MISMATCH:", f)
    print(f"reference check: {len(fails)} mismatch(es), {len(notes)} note(s)")
    sys.exit(1 if fails else 0)

if __name__ == "__main__":
    main()
