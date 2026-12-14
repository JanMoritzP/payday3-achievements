import { memo, useCallback, useDeferredValue, useEffect, useLayoutEffect, useMemo, useReducer, useRef, useState } from "react";
import type { Achievement } from "../shared/data";
import { download, filesFromDrop } from "../shared/data";
import { fitWarnings, isHeist, layout, oddChars, tagOf } from "./measure";
import { hashEdits, load, reducer, save, type State } from "./store";
import { fromLua, toLua, type Edits, type Field } from "./texts";

type View = "all" | "edited" | "warn" | `cat:${string}`;
const FIELDS: Field[] = ["name", "description"];
const valOf = (edits: Edits, a: Achievement, f: Field) => edits[a.id]?.[f] ?? a[f];

// ------------------------------------------------------------------------------------------------ warnings
interface RowWarn { name: string[]; description: string[]; any: boolean }
function useWarnings(list: Achievement[], edits: Edits): Map<string, RowWarn> {
  const prev = useRef(new Map<string, RowWarn>());
  return useMemo(() => {
    // heist pages reuse names on purpose (every heist has "Ghost", ...): duplicates only count on the same page
    const dupKey = (a: Achievement) => (a.category.startsWith("Heist: ") ? a.category : "*") + "|" + valOf(edits, a, "name").trim().toLowerCase();
    const count = new Map<string, number>();
    for (const a of list) count.set(dupKey(a), (count.get(dupKey(a)) || 0) + 1);
    const out = new Map<string, RowWarn>();
    for (const a of list) {
      const name = valOf(edits, a, "name"), desc = valOf(edits, a, "description");
      const fit = fitWarnings(a, name, desc);
      const w: RowWarn = { name: [], description: [], any: false };
      if (fit.name) w.name.push(fit.name);
      if ((count.get(dupKey(a)) || 0) > 1) w.name.push("same name as another achievement");
      if (fit.description) w.description.push(fit.description);
      if (oddChars(name + desc)) w.description.push("unusual characters may not show in-game");
      w.any = w.name.length + w.description.length > 0;
      // same warnings as before: keep the old object, so the row does not re-render
      const old = prev.current.get(a.id);
      out.set(a.id, old && old.name.join("|") === w.name.join("|") && old.description.join("|") === w.description.join("|") ? old : w);
    }
    prev.current = out;
    return out;
  }, [list, edits]);
}

// ------------------------------------------------------------------------------------------------ one text field
interface FieldProps {
  a: Achievement; field: Field; value: string; changed: boolean; warn: string[];
  onEdit: (id: string, f: Field, v: string, group: string) => void;
  onNav: (id: string, f: Field, dir: "next" | "down" | "up") => void;
  onFocusRow: (id: string) => void;
  onEndGroup: () => void;
}
let focusCounter = 0;
const TextField = memo(function TextField({ a, field, value, changed, warn, onEdit, onNav, onFocusRow, onEndGroup }: FieldProps) {
  // While focused, the field shows what is typed (even empty); the stored value follows. On leaving, an empty field
  // goes back to the default text (empty = default).
  const [draft, setDraft] = useState<string | null>(null);
  const start = useRef(""), group = useRef(""), escOnce = useRef(false);
  const ref = useRef<HTMLTextAreaElement & HTMLInputElement>(null);
  const shown = draft ?? value;
  useLayoutEffect(() => {   // auto height for descriptions
    const t = ref.current;
    if (t && t.tagName === "TEXTAREA") { t.style.height = "auto"; t.style.height = t.scrollHeight + 2 + "px"; }
  }, [shown]);
  useEffect(() => { if (draft !== null && document.activeElement !== ref.current) setDraft(null); }, [value]);   // undo while not focused
  const set = (v: string) => { setDraft(v); onEdit(a.id, field, v, group.current); };
  const props = {
    ref,
    className: `field ${field} ${changed ? "changed" : ""}`,
    "data-f": field,
    value: shown,
    placeholder: a[field],
    spellCheck: true,
    onFocus: () => { start.current = value; group.current = `${a.id}|${field}|${++focusCounter}`; escOnce.current = false; setDraft(value); onFocusRow(a.id); },
    onBlur: () => { setDraft(null); onEndGroup(); },
    onChange: (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => set(e.target.value.replace(/[\r\n]+/g, " ")),
    onKeyDown: (e: React.KeyboardEvent) => {
      if (e.key === "Enter" && !e.shiftKey) { e.preventDefault(); onNav(a.id, field, "next"); }
      else if (e.altKey && (e.key === "ArrowDown" || e.key === "ArrowUp")) { e.preventDefault(); onNav(a.id, field, e.key === "ArrowDown" ? "down" : "up"); }
      else if (e.key === "Escape") {
        e.preventDefault();
        if (!escOnce.current && shown !== start.current) { escOnce.current = true; set(start.current); }
        else (e.target as HTMLElement).blur();
      }
    },
  };
  return (
    <div className="cell">
      {field === "name" ? <input type="text" {...props} /> : <textarea rows={1} {...props} />}
      <div className="under">
        {changed ? <>
          <span className="def" title={a[field]}>{a[field]}</span>
          <button className="ghost" tabIndex={-1} title="Back to the default text" onMouseDown={e => e.preventDefault()}
            onClick={() => { onEdit(a.id, field, "", "revert" + ++focusCounter); setDraft(d => (d === null ? null : a[field])); }}>↺ default</button>
        </> : <span className="grow" />}
        {warn.map(w => <span key={w} className="w">⚠ {w}</span>)}
      </div>
    </div>
  );
});

// ------------------------------------------------------------------------------------------------ one achievement
interface RowProps {
  a: Achievement; name: string; desc: string; changedName: boolean; changedDesc: boolean; warn: RowWarn; focused: boolean;
  onEdit: FieldProps["onEdit"]; onNav: FieldProps["onNav"]; onFocusRow: FieldProps["onFocusRow"]; onEndGroup: () => void;
}
const Row = memo(function Row(p: RowProps) {
  const { a } = p;
  return (
    <div className={`row ${p.changedName || p.changedDesc ? "edited" : ""} ${p.focused ? "focus" : ""}`} data-row={a.id}>
      <div className="meta">
        <span className="id">{a.id}</span><span>{a.category}</span>
        <span>goal {a.goal}{a.unit ? " " + a.unit : ""}</span>
        {a.hidden && <span className="badge blue">hidden until done</span>}
      </div>
      <TextField a={a} field="name" value={p.name} changed={p.changedName} warn={p.warn.name} onEdit={p.onEdit} onNav={p.onNav} onFocusRow={p.onFocusRow} onEndGroup={p.onEndGroup} />
      <TextField a={a} field="description" value={p.desc} changed={p.changedDesc} warn={p.warn.description} onEdit={p.onEdit} onNav={p.onNav} onFocusRow={p.onFocusRow} onEndGroup={p.onEndGroup} />
    </div>
  );
});

// ------------------------------------------------------------------------------------------------ preview tile
function Preview({ a, edits }: { a: Achievement | undefined; edits: Edits }) {
  const wrap = useRef<HTMLDivElement>(null);
  const [width, setWidth] = useState(350);
  useLayoutEffect(() => {
    const el = wrap.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setWidth(el.clientWidth));
    ro.observe(el);
    return () => ro.disconnect();
  }, []);
  if (!a) return <div ref={wrap} />;
  const L = layout(a), w = L.inner + 28, scale = Math.min(1, width / w);
  return (
    <>
      <div ref={wrap} className="previewWrap" style={{ height: 92 * scale + 2 }}>
        <div className="tile" style={{ width: w, transform: `scale(${scale})`, transformOrigin: "0 0" }}>
          <div className="top"><div className="tn">{valOf(edits, a, "name")}</div><div className="ts">{tagOf(a)}</div></div>
          <div className="td">{a.hidden ? "???" : valOf(edits, a, "description")}</div>
          <div className="bot">
            <div className="bar" style={{ visibility: a.goal > 1 ? "visible" : "hidden" }}><i /></div>
            <div className="tp">{a.goal > 1 ? `37 / ${a.goal}${a.unit ? " " + a.unit : ""}` : "Incomplete"}</div>
          </div>
        </div>
      </div>
      <p className="note">Same size as the in-game tile (1080p). The game font differs a little, so the clip point is approximate.</p>
      <h2>Selected</h2>
      <div className="facts">
        <b>id</b><span>{a.id}</span>
        <b>event</b><span>{a.event}</span>
        <b>layout</b><span>{L.cols} columns{isHeist(a) ? " (heist page)" : ""}</span>
        {a.hidden && <><b>hidden</b><span>description shows as ??? until completed</span></>}
      </div>
    </>
  );
}

// ------------------------------------------------------------------------------------------------ find & replace
interface FindState { text: string; repl: string; name: boolean; description: boolean; caseSens: boolean }
const escapeRe = (s: string) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
function findRe(f: FindState) { return f.text ? new RegExp(escapeRe(f.text), f.caseSens ? "g" : "gi") : null; }

// ------------------------------------------------------------------------------------------------ the page
export function Editor({ data }: { data: Achievement[] }) {
  const byId = useMemo(() => new Map(data.map(a => [a.id, a])), [data]);
  const [state, dispatch] = useReducer(reducer(byId), undefined, (): State => ({ ...load(), undo: [], redo: [], group: null }));
  const { edits } = state;
  useEffect(() => save(state), [state.edits, state.orphans, state.exportedHash]);

  const [view, setView] = useState<View>("all");
  const [queryInput, setQueryInput] = useState("");
  const query = useDeferredValue(queryInput.trim().toLowerCase());
  const [focusId, setFocusId] = useState<string | null>(null);
  const [heistsOpen, setHeistsOpen] = useState(false);
  const [findOpen, setFindOpen] = useState(false);
  const [find, setFind] = useState<FindState>({ text: "", repl: "", name: true, description: true, caseSens: false });
  const [toast, setToast] = useState<string | null>(null);
  const [dragging, setDragging] = useState(false);
  const toastTimer = useRef<number>();
  const say = useCallback((m: string) => { setToast(m); clearTimeout(toastTimer.current); toastTimer.current = window.setTimeout(() => setToast(null), 2800); }, []);
  const searchRef = useRef<HTMLInputElement>(null), findRef = useRef<HTMLInputElement>(null), fileRef = useRef<HTMLInputElement>(null);
  const listRef = useRef<HTMLElement>(null);

  const warnings = useWarnings(data, edits);
  // Categories in definition order; heist pages are grouped under one folding entry.
  const cats = useMemo(() => {
    const m = new Map<string, { n: number; e: number; w: number }>();
    for (const a of data) {
      const c = m.get(a.category) || { n: 0, e: 0, w: 0 };
      c.n++; if (edits[a.id]) c.e++; if (warnings.get(a.id)?.any) c.w++;
      m.set(a.category, c);
    }
    return m;
  }, [data, edits, warnings]);
  const visible = useMemo(() => data.filter(a => {
    if (view === "edited" && !edits[a.id]) return false;
    if (view === "warn" && !warnings.get(a.id)?.any) return false;
    if (view.startsWith("cat:") && a.category !== view.slice(4)) return false;
    if (!query) return true;
    return [a.id, a.category, a.name, a.description, valOf(edits, a, "name"), valOf(edits, a, "description")].some(s => s.toLowerCase().includes(query));
  }), [data, view, query, edits, warnings]);
  const nEdited = Object.keys(edits).length;
  const nWarn = useMemo(() => data.filter(a => warnings.get(a.id)?.any).length, [data, warnings]);
  const dirty = nEdited > 0 && hashEdits(edits) !== state.exportedHash;

  // ---- editing callbacks (stable, so rows only re-render when their own text changes)
  const onEdit = useCallback((id: string, field: Field, value: string, group: string) => dispatch({ type: "set", id, field, value, group }), []);
  const onEndGroup = useCallback(() => dispatch({ type: "endGroup" }), []);
  const onFocusRow = useCallback((id: string) => setFocusId(id), []);
  const visibleRef = useRef(visible);
  visibleRef.current = visible;
  const focusField = (id: string, f: Field) => {
    const el = listRef.current?.querySelector<HTMLInputElement>(`[data-row="${CSS.escape(id)}"] [data-f="${f}"]`);
    if (!el) return;
    el.focus();
    el.setSelectionRange(el.value.length, el.value.length);
    el.closest(".row")?.scrollIntoView({ block: "nearest" });
  };
  const onNav = useCallback((id: string, f: Field, dir: "next" | "down" | "up") => {
    const list = visibleRef.current, i = list.findIndex(a => a.id === id);
    if (dir === "next") {
      if (f === "name") return focusField(id, "description");
      if (list[i + 1]) focusField(list[i + 1].id, "name");
    } else {
      const t = list[i + (dir === "down" ? 1 : -1)];
      if (t) focusField(t.id, f);
    }
  }, []);

  // ---- file in / out
  const exportFile = useCallback(() => {
    download("texts.lua", toLua({ ...state.orphans, ...edits }));
    dispatch({ type: "exported" });
    say("texts.lua downloaded → put it into ue4ss/Mods/PD3Achievements/ (next to save.lua)");
  }, [edits, state.orphans, say]);
  const copyFile = () => navigator.clipboard.writeText(toLua({ ...state.orphans, ...edits })).then(
    () => { dispatch({ type: "exported" }); say("texts.lua copied to the clipboard"); },
    () => say("The clipboard is not available here: use Export"));
  const importText = useCallback((text: string, name = "file") => {
    let got: Edits;
    try { got = fromLua(text); } catch (e) { say(`${name} is not a readable texts.lua: ${(e as Error).message}`); return; }
    const ids = Object.keys(got), unknown = ids.filter(id => !byId.has(id)).length;
    (document.activeElement as HTMLElement | null)?.blur();
    dispatch({ type: "import", edits: got });
    say(`Imported ${ids.length - unknown} achievement${ids.length - unknown === 1 ? "" : "s"}${unknown ? ` · ${unknown} unknown id(s) kept for export` : ""} · Ctrl+Z undoes it`);
  }, [byId, say]);

  // ---- find & replace
  const re = findRe(find);
  const findFields = FIELDS.filter(f => find[f]);
  const findStats = useMemo(() => {
    if (!re) return null;
    let n = 0, rows = 0;
    for (const a of visible) { let hit = 0; for (const f of findFields) hit += (valOf(edits, a, f).match(re) || []).length; n += hit; if (hit) rows++; }
    return { n, rows };
  }, [visible, edits, find.text, find.caseSens, find.name, find.description]);
  const replaceAll = () => {
    if (!re) return;
    const changes: { id: string; field: Field; value: string }[] = [];
    for (const a of visible) for (const f of findFields) {
      const cur = valOf(edits, a, f), next = cur.replace(re, () => find.repl);
      if (next !== cur) changes.push({ id: a.id, field: f, value: next });
    }
    if (!changes.length) return say("Nothing to replace");
    (document.activeElement as HTMLElement | null)?.blur();
    dispatch({ type: "batch", changes });
    say(`Replaced in ${changes.length} field${changes.length === 1 ? "" : "s"} · Ctrl+Z undoes it`);
  };
  const resetAll = () => {
    if (!nEdited) return say("No edits");
    if (!confirm(`Reset all ${nEdited} edited achievements to the default texts? (Ctrl+Z still brings them back.)`)) return;
    dispatch({ type: "batch", changes: Object.entries(edits).flatMap(([id, e]) => (Object.keys(e) as Field[]).map(field => ({ id, field, value: "" }))) });
  };
  const undo = useCallback(() => {
    if (!state.undo.length) return say("Nothing to undo");
    (document.activeElement as HTMLElement | null)?.blur();
    dispatch({ type: "undo" });
  }, [state.undo.length, say]);
  const redo = useCallback(() => {
    if (!state.redo.length) return;
    (document.activeElement as HTMLElement | null)?.blur();
    dispatch({ type: "redo" });
  }, [state.redo.length]);

  // ---- keyboard + drag & drop
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const mod = e.ctrlKey || e.metaKey, k = e.key.toLowerCase();
      const inText = (e.target as HTMLElement).matches?.("input, textarea");
      if (mod && k === "s") { e.preventDefault(); exportFile(); }
      else if (mod && k === "h") { e.preventDefault(); setFindOpen(true); setTimeout(() => { findRef.current?.focus(); findRef.current?.select(); }); }
      else if (mod && k === "f") { e.preventDefault(); searchRef.current?.focus(); searchRef.current?.select(); }
      else if (mod && k === "z" && !e.shiftKey) { e.preventDefault(); undo(); }
      else if (mod && (k === "y" || (k === "z" && e.shiftKey))) { e.preventDefault(); redo(); }
      else if (!inText && e.key === "/") { e.preventDefault(); searchRef.current?.focus(); }
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [exportFile, undo, redo]);
  useEffect(() => {
    let depth = 0;
    const has = (e: DragEvent) => Array.from(e.dataTransfer?.types || []).includes("Files");
    const enter = (e: DragEvent) => { if (!has(e)) return; e.preventDefault(); depth++; setDragging(true); };
    const leave = () => { depth = Math.max(0, depth - 1); if (!depth) setDragging(false); };
    const over = (e: DragEvent) => { if (has(e)) e.preventDefault(); };
    const drop = async (e: DragEvent) => {
      if (!has(e)) return;
      e.preventDefault(); depth = 0; setDragging(false);
      const files = (await filesFromDrop(e.dataTransfer!)).filter(f => /\.(lua|txt)$/i.test(f.name));
      const f = files.find(x => /texts/i.test(x.name)) || files[0];
      if (f) importText(await f.text(), f.name); else say("Drop a texts.lua file");
    };
    window.addEventListener("dragenter", enter); window.addEventListener("dragleave", leave);
    window.addEventListener("dragover", over); window.addEventListener("drop", drop);
    return () => {
      window.removeEventListener("dragenter", enter); window.removeEventListener("dragleave", leave);
      window.removeEventListener("dragover", over); window.removeEventListener("drop", drop);
    };
  }, [importText, say]);
  useEffect(() => { document.title = `PD3 Achievements · Texts (${data.length})`; }, [data.length]);
  useEffect(() => { listRef.current?.scrollTo({ top: 0 }); }, [view]);
  useEffect(() => { if (view.startsWith("cat:Heist: ")) setHeistsOpen(true); }, [view]);

  const focused = (focusId && byId.get(focusId)) || visible[0];
  const heistCats = [...cats.keys()].filter(c => c.startsWith("Heist: "));
  const heistTotals = heistCats.reduce((t, c) => { const x = cats.get(c)!; return { n: t.n + x.n, e: t.e + x.e }; }, { n: 0, e: 0 });
  const NavItem = ({ v, label, n, e, w }: { v: View; label: string; n: number; e?: number; w?: number }) => (
    <div className={`item ${view === v ? "on" : ""}`} onClick={() => setView(v)} title={label}>
      <span className="label">{label}</span>
      <span className="n">{e ? <span className="e">{e} edited · </span> : null}{w ? <span className="wn">{w} ⚠ · </span> : null}{n}</span>
    </div>
  );

  return (
    <div className="editor">
      <header className="top">
        <h1>PD3 <span>Achievements</span> · Texts</h1>
        <input ref={searchRef} className="search" type="search" placeholder="Search name, description or id…   ( / )" value={queryInput}
          onChange={e => setQueryInput(e.target.value)}
          onKeyDown={e => {
            if (e.key === "Escape") setQueryInput("");
            if (e.key === "Enter" && visible[0]) { e.preventDefault(); focusField(visible[0].id, "name"); }
          }} />
        <button onClick={() => { setFindOpen(o => !o); setTimeout(() => findRef.current?.focus()); }} title="Find and replace (Ctrl+H)">Find &amp; replace</button>
        <button onClick={undo} disabled={!state.undo.length} title="Undo (Ctrl+Z)">Undo</button>
        <button onClick={redo} disabled={!state.redo.length} title="Redo (Ctrl+Y)">Redo</button>
        <button onClick={() => fileRef.current?.click()} title="Load a texts.lua (or drop it on the page)">Import</button>
        <button onClick={copyFile} title="Copy texts.lua to the clipboard">Copy</button>
        <button className="primary" onClick={exportFile} title="Download texts.lua (Ctrl+S)">Export texts.lua</button>
        <div className="status">
          <b>{nEdited}</b> edited · saved in this browser{dirty ? <> · <span className="warn">not exported yet</span></> : nEdited ? " · exported" : ""}
        </div>
        <input ref={fileRef} type="file" accept=".lua,.txt" hidden onChange={async e => {
          const f = e.target.files?.[0]; e.target.value = "";
          if (f) importText(await f.text(), f.name);
        }} />
      </header>
      {findOpen && (
        <div className="findBar">
          <input ref={findRef} type="text" placeholder="Find" value={find.text} onChange={e => setFind({ ...find, text: e.target.value })}
            onKeyDown={e => { if (e.key === "Escape") setFindOpen(false); }} />
          <input type="text" placeholder="Replace with" value={find.repl} onChange={e => setFind({ ...find, repl: e.target.value })}
            onKeyDown={e => { if (e.key === "Enter") replaceAll(); if (e.key === "Escape") setFindOpen(false); }} />
          <label><input type="checkbox" checked={find.name} onChange={e => setFind({ ...find, name: e.target.checked })} /> names</label>
          <label><input type="checkbox" checked={find.description} onChange={e => setFind({ ...find, description: e.target.checked })} /> descriptions</label>
          <label><input type="checkbox" checked={find.caseSens} onChange={e => setFind({ ...find, caseSens: e.target.checked })} /> match case</label>
          <span className="findCount">{findStats ? `${findStats.n} match${findStats.n === 1 ? "" : "es"} in ${findStats.rows} achievement${findStats.rows === 1 ? "" : "s"} (in view)` : ""}</span>
          <button onClick={replaceAll} disabled={!findStats?.n}>Replace all in view</button>
          <button className="ghost" onClick={() => setFindOpen(false)} title="Close (Esc)">✕</button>
        </div>
      )}
      <nav className="side">
        <NavItem v="all" label="All achievements" n={data.length} e={nEdited} />
        <NavItem v="edited" label="Edited" n={nEdited} />
        <NavItem v="warn" label="Warnings" n={nWarn} />
        <div className="sep"><span>Categories</span></div>
        {[...cats.entries()].filter(([c]) => !c.startsWith("Heist: ")).map(([c, x]) => <NavItem key={c} v={`cat:${c}`} label={c} n={x.n} e={x.e} />)}
        {heistCats.length > 0 && <>
          <div className="sep" onClick={() => setHeistsOpen(o => !o)}>
            <span>{heistsOpen ? "▾" : "▸"} Heists ({heistCats.length})</span>
            <span className="n">{heistTotals.e ? <span className="e">{heistTotals.e} edited · </span> : null}{heistTotals.n}</span>
          </div>
          {heistsOpen && <div className="sub">
            {heistCats.map(c => <NavItem key={c} v={`cat:${c}`} label={c.slice(7)} n={cats.get(c)!.n} e={cats.get(c)!.e} />)}
          </div>}
        </>}
      </nav>
      <main ref={listRef} className="list">
        {visible.length ? visible.map(a => (
          <Row key={a.id} a={a} name={valOf(edits, a, "name")} desc={valOf(edits, a, "description")}
            changedName={edits[a.id]?.name !== undefined} changedDesc={edits[a.id]?.description !== undefined}
            warn={warnings.get(a.id)!} focused={focused?.id === a.id}
            onEdit={onEdit} onNav={onNav} onFocusRow={onFocusRow} onEndGroup={onEndGroup} />
        )) : <div className="empty">Nothing here{queryInput ? ` for “${queryInput}”` : ""}.</div>}
      </main>
      <aside className="panel">
        <h2>Preview in the menu</h2>
        <Preview a={focused} edits={edits} />
        <h2>Shortcuts</h2>
        <div className="keys">
          <kbd>/</kbd><span>search (Enter: first result)</span>
          <kbd>Enter</kbd><span>name → description → next achievement</span>
          <kbd>Alt ↑ ↓</kbd><span>same field, previous / next achievement</span>
          <kbd>Esc</kbd><span>undo the field you are in (twice: leave it)</span>
          <kbd>Ctrl Z / Y</kbd><span>undo / redo (also bulk changes)</span>
          <kbd>Ctrl H</kbd><span>find &amp; replace</span>
          <kbd>Ctrl S</kbd><span>export texts.lua</span>
        </div>
        <p className="note" style={{ marginTop: 16 }}>Edits are kept in this browser automatically. <b>Export</b> and put <code>texts.lua</code> into{" "}
          <code>ue4ss/Mods/PD3Achievements/</code>, next to <code>save.lua</code>. An empty field means the default text.
          Drop an existing <code>texts.lua</code> on the page to continue editing it.</p>
        <button className="ghost" onClick={resetAll}>Reset all edits…</button>
      </aside>
      {dragging && <div className="drop">Drop texts.lua to import</div>}
      {toast && <div className="toast">{toast}</div>}
    </div>
  );
}
