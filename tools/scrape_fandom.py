"""Scrapes the PAYDAY 3 part of the PAYDAY fandom wiki (payday.fandom.com) and extracts game facts the mod uses.

    python3 tools/scrape_fandom.py            download every article + template, keep the PAYDAY 3 pages, extract
    python3 tools/scrape_fandom.py --offline  only re-extract from the pages already in wiki/external/fandom/

Writes
    wiki/external/fandom/pages/*.wiki      raw wikitext of every PAYDAY 3 page (and the PD3 templates)
    wiki/external/pd3_reference.json       extracted facts: weapons (+ internal names), Overkill weapons, throwables,
                                           deployables, tools, heists (+ internal map names, loot, tactic),
                                           loot values, enemies (+ internal names), official achievements,
                                           challenges, risks, modifiers, skills, consumables
    wiki/reference.md                      the same as tables + a "mod vs wiki" check (tools/reference_check.lua)

Wiki text is CC BY-SA 3.0 (https://www.fandom.com/licensing); the pages keep their titles for attribution.
Uses the MediaWiki API only (no HTML scraping), 50 pages per request."""
import json, pathlib, re, sys, time, urllib.parse, urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
EXT = ROOT / "wiki" / "external"
PAGES = EXT / "fandom" / "pages"
API = "https://payday.fandom.com/api.php"
UA = "pd3-achievements-mod-reference-scraper"

# ------------------------------------------------------------------ download
def api(params):
    params = dict(params, format="json")
    url = API + "?" + urllib.parse.urlencode(params)
    for attempt in range(6):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            return json.load(urllib.request.urlopen(req, timeout=60))
        except Exception as e:  # network hiccups: back off and retry
            print("  retry:", e, file=sys.stderr)
            time.sleep(2 * (attempt + 1))
    raise SystemExit("fandom API unreachable")

def dump_namespace(ns):
    pages, cont = {}, {}
    while True:
        r = api(dict(action="query", generator="allpages", gapnamespace=ns, gaplimit=50, gapfilterredir="nonredirects",
                     prop="revisions|categories", rvprop="content", rvslots="main", cllimit="max", **cont))
        for p in r.get("query", {}).get("pages", {}).values():
            e = pages.setdefault(p["title"], {"cats": [], "text": None})
            if "revisions" in p:
                e["text"] = p["revisions"][0]["slots"]["main"]["*"]
            e["cats"] += [c["title"].replace("Category:", "") for c in p.get("categories", [])]
        if "continue" not in r:
            return pages
        cont = r["continue"]
        print(f"  namespace {ns}: {len(pages)} pages", end="\r", file=sys.stderr)

PD3_CATS = re.compile(r"payday 3", re.I)
NAVBOXES = ["Template:Navbox PAYDAY 3", "Template:Navbox PD3 Heists", "Template:Navbox PD3 Weapons",
            "Template:Navbox PD3 Skills", "Template:Payday 3 skills", "Template:Payday 3 DLC"]
EXTRA = ["Achievements (Payday 3)", "Challenges (Payday 3)", "Legacy Challenges", "Risks", "Consumables",
         "Smash & Grab", "OVERKILL Weapons", "Loot (Payday 3)", "Enemies (Payday 3)", "Modifiers (Payday 3)"]

def links(text):
    return {m.group(1).strip().replace("_", " ") for m in re.finditer(r"\[\[([^\]|#:]+)(?:[|#][^\]]*)?\]\]", text or "")}

def is_pd3(title, page):
    return (any(PD3_CATS.search(c) for c in page["cats"]) or re.search(r"\((payday|PAYDAY) 3\)", title)
            or title.startswith("Template:Pd3") or "PD3" in title or "pd3" in title)

def download():
    print("downloading articles ...", file=sys.stderr)
    articles = dump_namespace(0)
    print(f"\ndownloading templates ...", file=sys.stderr)
    templates = dump_namespace(10)
    keep = {t for t, p in articles.items() if p["text"] and is_pd3(t, p)}
    keep |= {t for t, p in templates.items() if p["text"] and is_pd3(t, p)}
    for nb in NAVBOXES:
        keep.add(nb)
        keep |= {l for l in links(templates.get(nb, {}).get("text")) if l in articles}
    keep |= {t for t in EXTRA if t in articles}
    allp = {**articles, **templates}
    if PAGES.exists():
        for f in PAGES.glob("*.wiki"):
            f.unlink()
    PAGES.mkdir(parents=True, exist_ok=True)
    index = {}
    for t in sorted(keep):
        p = allp.get(t)
        if not p or not p["text"]:
            continue
        fn = re.sub(r"[^\w\-.()&' ]", "_", t).replace(" ", "_") + ".wiki"
        (PAGES / fn).write_text(p["text"], encoding="utf-8")
        index[t] = {"file": fn, "cats": sorted(set(p["cats"]))}
    (EXT / "fandom" / "index.json").write_text(json.dumps(index, indent=1, sort_keys=True), encoding="utf-8")
    print(f"kept {len(index)} of {len(articles)} articles + {len(templates)} templates", file=sys.stderr)

def load_pages():
    index = json.loads((EXT / "fandom" / "index.json").read_text(encoding="utf-8"))
    return {t: {"cats": e["cats"], "text": (PAGES / e["file"]).read_text(encoding="utf-8")} for t, e in index.items()}

# ------------------------------------------------------------------ wikitext helpers
def templates(text, name):
    """All calls of template `name` (case-insensitive) as (positional list, named dict); nesting-aware."""
    out, low, key = [], text.lower(), "{{" + name.lower()
    i = 0
    while True:
        i = low.find(key, i)
        if i < 0:
            return out
        after = low[i + len(key): i + len(key) + 1]
        if after not in ("|", "\n", "}", " "):
            i += 1
            continue
        depth, j, start = 0, i, i + len(key)
        while j < len(text):
            if text.startswith("{{", j):
                depth += 1; j += 2; continue
            if text.startswith("}}", j):
                depth -= 1; j += 2
                if depth == 0:
                    break
                continue
            j += 1
        body = text[start: j - 2]
        parts, buf, d, k = [], "", 0, 0
        while k < len(body):  # split on top-level |
            two = body[k:k + 2]
            if two in ("{{", "[["):
                d += 1; buf += two; k += 2; continue
            if two in ("}}", "]]"):
                d -= 1; buf += two; k += 2; continue
            if body[k] == "|" and d == 0:
                parts.append(buf); buf = ""; k += 1; continue
            buf += body[k]; k += 1
        parts.append(buf)
        pos, named = [], {}
        for p in parts[1:]:
            m = re.match(r"\s*([\w &\-]+?)\s*=(.*)$", p, re.S)
            if m and "[[" not in m.group(1):
                named[m.group(1).strip().lower()] = m.group(2).strip()
            else:
                pos.append(p.strip())
        out.append((pos, named))
        i = j

def clean(s):
    s = s or ""
    s = re.sub(r"<ref[^>]*>.*?</ref>|<ref[^>]*/>", "", s, flags=re.S)
    s = re.sub(r"<br\s*/?>", " / ", s)
    s = re.sub(r"<[^>]+>", "", s)
    for _ in range(4):
        s = re.sub(r"\{\{\s*(?:color|Color)\s*\|[^|{}]*\|([^{}]*?)\}\}", r"\1", s)
        s = re.sub(r"\{\{\s*tooltip\s*\|([^|{}]*)\|[^{}]*\}\}", r"\1", s, flags=re.I)
        s = re.sub(r"\{\{•\}\}", " · ", s)
        s = re.sub(r"\{\{[^{}]*\}\}", "", s)
    s = re.sub(r"\[\[(?:File|Image):[^\]]*\]\]", "", s)
    s = re.sub(r"\[\[[^\]|]*\|([^\]]*)\]\]", r"\1", s)
    s = re.sub(r"\[\[([^\]]*)\]\]", r"\1", s)
    s = re.sub(r"\[https?://\S+ ([^\]]*)\]", r"\1", s)
    s = s.replace("'''", "").replace("''", "").replace("&nbsp;", " ")
    return re.sub(r"\s+", " ", s).strip(" /")

def navbox_rows(text):
    """Navbox tables: {tab: [(row heading, [(page, label, colour)])]}."""
    out, tab = {}, "main"
    for line in text.split("\n"):
        m = re.match(r"^<tabber>(\w[\w ]*)=|^\|-\|(\w[\w ]*)=", line)
        if m:
            tab = m.group(1) or m.group(2)
        hm = re.match(r"^\|\s*style=[^|]*\|\s*(.+)$", line)
        if hm and "colspan" not in line:
            heading = clean(hm.group(1))
            out.setdefault(tab, []).append([heading, []])
            continue
        if "colspan=2" in line.replace(" ", "") and out.get(tab):
            for lm in re.finditer(r"\[\[([^\]|]+)\|\{\{\s*color\|(\w+)\|", line, re.I):
                raw = line[lm.start():].split("]]")[0].split("|", 1)[1]
                label = clean(re.sub(r"\{\{\s*color\|\w+\|", "", raw, flags=re.I).replace("}}", ""))
                out[tab][-1][1].append((lm.group(1).strip(), label.strip(), lm.group(2).lower()))
    return out

WTYPE = {"0": "overkill", "1": "ar", "2": "shotgun", "3": "pistol", "4": "smg", "5": "lmg", "6": "marksman", "7": "revolver"}
ROW_CAT = {"Assault Rifles": "ar", "Dual": "dual", "LMGs": "lmg", "Marksman Rifles": "marksman", "Shotguns": "shotgun",
           "SMGs": "smg", "Pistols": "pistol", "Revolvers": "revolver"}
SOURCE = {"white": "base", "crimebond": "crimebond", "dlc": "dlc", "cyan": "heist only"}

def infobox(text, names):
    for n in names:
        t = templates(text, n)
        if t:
            return t[0][1]
    return {}

def int_names(v):
    v = clean(v or "")
    if v.upper() in ("N/A", "TBA", "-", ""):
        return []
    return [x.strip() for x in re.split(r"\s*/\s*|,", v) if x.strip() and x.strip() not in ("N/A", "-", "TBA")]

# ------------------------------------------------------------------ extraction
def extract(P):
    R = {"source": "https://payday.fandom.com (CC BY-SA 3.0)", "scraped": time.strftime("%Y-%m-%d")}
    text = lambda t: (P.get(t) or {}).get("text") or ""

    # weapons: navbox (category, source) + page infobox (internal name, type)
    nav = navbox_rows(text("Template:Navbox PD3 Weapons"))
    weapons, overkill, utility = [], [], {}
    for tab, rows in nav.items():
        for heading, items in rows:
            for page, label, colour in items:
                ib = infobox(text(page), ["Infobox weapon pd3", "Pd3overkillweapons", "Pd3sociopathinfo", "Pd3interceptorinfo",
                                          "Pd3throwable", "Pd3projectile", "Pd3deployable", "Pd3tool", "Pd3sentry"])
                e = {"name": label, "page": page, "source": SOURCE.get(colour, colour)}
                if ib.get("int_name") is not None:
                    e["int_name"] = int_names(ib.get("int_name"))
                if tab in ("Primary", "Secondary"):
                    e["slot"] = tab.lower()
                    e["cat"] = ROW_CAT.get(heading, heading.lower())
                    if ib.get("wtype") in WTYPE:
                        e["wtype"] = WTYPE[ib["wtype"]]
                    weapons.append(e)
                elif tab == "Overkill":
                    e["kind"] = heading.lower()
                    overkill.append(e)
                elif tab == "Utility":
                    if "damage" in ib:
                        e["damage"] = clean(ib["damage"])
                    first = re.search(r"'''[^']+'''[^\n]*", text(page))
                    if first:
                        e["summary"] = clean(first.group(0))[:300]
                    utility.setdefault(heading.lower(), []).append(e)
    # dual weapons: the navbox splits them as "Revolvers: Outlaw / Shotguns: Grimshot"
    for w in weapons:
        if w["cat"] == "dual":
            w["name"] = "Dual " + w["name"] if not w["name"].startswith("Dual") else w["name"]
    R["weapons"], R["overkill"] = weapons, overkill
    for k, v in utility.items():
        R[k] = v
    for t in R.get("throwables", []):
        dmg = t.get("damage", "")
        t["lethal"] = not dmg.startswith("0") or "kill" in dmg.lower()

    # heists: navbox groups + infobox
    heists = []
    for tab, rows in navbox_rows(text("Template:Navbox PD3 Heists")).items():
        for heading, items in rows:
            for page, label, _ in items:
                ib = infobox(text(page), ["Infobox Heist PD3"])
                tactic = {"1": "loud", "2": "stealth", "3": "any"}.get((ib.get("loud or stealth") or "").strip())
                heists.append({"name": label, "page": page, "group": heading, "int_name": int_names(ib.get("int_name") or ib.get("int")),
                               "tactic": tactic, "loot": [x for x in clean(ib.get("loot", "")).split(" / ") if x],
                               "bag_limit": clean(ib.get("baglimit", "")) or None,
                               "side_hustle": "PAYDAY 3 Side Hustle heists" in (P.get(page) or {}).get("cats", [])})
    R["heists"] = heists

    # loot values (Loot (Payday 3)): section, item, heist, Normal/Hard/Very Hard/Overkill
    loot, section = [], None
    for line in text("Loot (Payday 3)").split("\n"):
        m = re.match(r"^=+\s*([^=]+?)\s*=+$", line)
        if m:
            section = m.group(1)
        for pos, _ in templates(line, "Pd3loot"):
            if len(pos) >= 6:
                loot.append({"section": section, "item": clean(pos[0]), "heist": clean(pos[1]),
                             "values": [clean(x) for x in pos[2:6]]})
    R["loot"] = loot

    # enemies: per-page infoboxes (internal names) + the unique-opponent box
    enemies = []
    for t, p in sorted(P.items()):
        for _, ib in templates(p["text"], "Infobox enemy pd3") + templates(p["text"], "Pd3enemy2"):
            name = clean(ib.get("name") or t.replace(" (Payday 3)", ""))
            if t == "Enemies (Payday 3)" and name == "Bulldozer":
                name = "Mason Laurent (boss Bulldozer)"
            enemies.append({"name": name, "page": t, "type": clean(ib.get("type", "")), "int_name": int_names(ib.get("int_name"))})
    R["enemies"] = enemies

    # official achievements, risks, modifiers
    def achievement_list(t):
        out = []
        for pos, named in templates(text(t), "Achievement"):
            name = clean(pos[0]) if pos else ""
            desc = named.get("3") or (pos[2] if len(pos) > 2 else (pos[1] if len(pos) > 1 else ""))
            out.append({"name": name, "description": clean(desc)})
        return out
    R["achievements"] = achievement_list("Achievements (Payday 3)")
    R["modifiers"] = achievement_list("Modifiers (Payday 3)")
    R["risks"] = [{"name": clean(n.get("risk", "")), "loud": clean(n.get("loudeffect1", "")),
                   "stealth": clean(n.get("stealtheffect1", ""))} for _, n in templates(text("Risks"), "Pd3risks")]

    # challenges (current) and daily challenges; legacy challenges (table rows)
    ch, section = [], None
    for chunk in re.split(r"(?m)^(=+[^=\n]+=+)\s*$", text("Challenges (Payday 3)")):
        m = re.match(r"^=+\s*([^=]+?)\s*=+$", chunk)
        if m:
            section = m.group(1); continue
        for pos, n in templates(chunk, "Pd3challenges"):
            ch.append({"section": section, "name": clean(n.get("name", "")), "description": clean(n.get("desc", ""))})
        for pos, n in templates(chunk, "Pd3challengesdaily"):
            ch.append({"section": "Daily", "name": "", "description": clean(n.get("desc", ""))})
    R["challenges"] = ch
    legacy = []
    for row in re.split(r"\n\|-", text("Legacy Challenges")):
        cells = [clean(c.split("|", 1)[1] if "style=" in c.split("|", 1)[0] and "|" in c else c)
                 for c in re.split(r"\n\|", "\n" + row.strip())[1:]]
        if len(cells) >= 2 and cells[0] and not cells[0].startswith("!") and len(cells[1]) > 10:
            legacy.append({"name": cells[0], "description": cells[1]})
    R["legacy_challenges"] = legacy

    # skills
    skills = {}
    for t, p in P.items():
        for pos, n in templates(p["text"], "SkillPD3New"):
            if len(pos) >= 3 and clean(pos[0]):
                skills.setdefault(clean(pos[0]), {"name": clean(pos[0]), "tree": clean(pos[1]), "line": clean(pos[2]),
                                                  "basic": clean(pos[6]) if len(pos) > 6 else "",
                                                  "ace": clean(pos[7]) if len(pos) > 7 else ""})
        for _, n in templates(p["text"], "SkillPD3"):
            name = clean(n.get("name") or t)
            legacy = "(Legacy)" in t or "removed from PAYDAY 3" in p["text"][:300]
            key = name + (" (legacy)" if legacy else "")
            if key not in skills:
                skills[key] = {"name": name, "tree": clean(n.get("tree", "")), "line": "", "tier": clean(n.get("tier", "")),
                               "basic": clean(n.get("basic", "")), "ace": clean(n.get("ace", "")), "legacy": legacy}
    R["skills"] = sorted(skills.values(), key=lambda s: (s.get("legacy", False), s["tree"], s["line"], s["name"]))
    R["consumables"] = [clean(m) for m in re.findall(r"^\|?-?\|?([A-Z][\w ]+)=\s*$", text("Consumables"), re.M)]
    return R

def main():
    if "--offline" not in sys.argv:
        download()
    R = extract(load_pages())
    (EXT / "pd3_reference.json").write_text(json.dumps(R, indent=1, ensure_ascii=False), encoding="utf-8")
    print("extracted:", ", ".join(f"{k} {len(v)}" for k, v in R.items() if isinstance(v, list)))

if __name__ == "__main__":
    main()
