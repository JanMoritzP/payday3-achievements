import { useCallback, useDeferredValue, useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import { filesFromDrop } from "../shared/data";
import { ErrorBoundary } from "../shared/ErrorBoundary";
import {
  classOf, fnName, loadFiles, merge, moduleOf, normalize, sampleText, signature,
  type EventRef, type Fn, type LoadResult, type Snapshot, type WikiData,
} from "./model";

// ------------------------------------------------------------------------------------------------ routing (#/page/arg)
function useRoute(): [string, string, (to: string) => void] {
  const read = () => decodeURIComponent(location.hash.replace(/^#\/?/, ""));
  const [h, setH] = useState(read);
  useEffect(() => {
    const on = () => { setH(read()); document.querySelector(".wikiMain")?.scrollTo({ top: 0 }); };
    window.addEventListener("hashchange", on);
    return () => window.removeEventListener("hashchange", on);
  }, []);
  const i = h.indexOf("/");
  const go = useCallback((to: string) => { location.hash = "#/" + to; }, []);
  return [i < 0 ? h || "overview" : h.slice(0, i), i < 0 ? "" : h.slice(i + 1), go];
}
const href = (page: string, arg?: string) => "#/" + page + (arg !== undefined ? "/" + encodeURIComponent(arg) : "");
const L = ({ to, arg, children }: { to: string; arg?: string; children: ReactNode }) => <a href={href(to, arg)}>{children}</a>;

const fmtN = (n: number) => n.toLocaleString("en-US");
const fmtT = (t?: number) => (t === undefined || t === null ? "" : `${Math.floor(t / 60)}:${String(Math.floor(t % 60)).padStart(2, "0")}`);
const has = (q: string, ...s: (string | undefined)[]) => !q || s.some(x => x && x.toLowerCase().includes(q));
const STATUS: Record<string, [string, string]> = {
  verified: ["verified", "green"], partial: ["partly verified", "orange"], unverified: ["UNVERIFIED", "red"], nohook: ["NO HOOK YET", "red"],
};
function Status({ s }: { s: string }) { const [t, c] = STATUS[s] || [s, ""]; return <span className={`badge ${c}`}>{t}</span>; }
function Heists({ heists, name, max = 4 }: { heists: Record<string, number>; name: (id: string) => string; max?: number }) {
  const keys = Object.keys(heists).sort((a, b) => heists[b] - heists[a]);
  return <>{keys.slice(0, max).map((k, i) => <span key={k}>{i ? ", " : ""}{k === "menu" ? "menu" : <L to="heists" arg={k}>{name(k)}</L>} <span className="dim">{fmtN(heists[k])}</span></span>)}
    {keys.length > max && <span className="dim"> +{keys.length - max}</span>}</>;
}
function Copy({ text }: { text: string }) {
  const [done, setDone] = useState(false);
  return <button className="ghost copy" title="Copy" onClick={() => navigator.clipboard.writeText(text).then(() => { setDone(true); setTimeout(() => setDone(false), 1200); })}>{done ? "copied" : "copy"}</button>;
}
function More<T>({ items, render, step = 300 }: { items: T[]; render: (x: T) => ReactNode; step?: number }) {
  const [n, setN] = useState(step);
  useEffect(() => setN(step), [items, step]);
  return <>{items.slice(0, n).map(render)}{items.length > n && <tr><td colSpan={99}><button onClick={() => setN(n + step * 3)}>Show more ({fmtN(items.length - n)} left)</button></td></tr>}</>;
}

// ------------------------------------------------------------------------------------------------ the app
const TABS: [string, string][] = [
  ["overview", "Overview"], ["events", "Events"], ["functions", "Game functions"], ["heists", "Heists"],
  ["missions", "Missions"], ["lookups", "Lookups"], ["achievements", "Achievements"], ["all", "All functions"],
];

export function Wiki({ data }: { data: WikiData }) {
  const builtIn = useMemo(() => normalize(data.collected), [data]);
  const [loaded, setLoaded] = useState<LoadResult | null>(null);
  const [source, setSource] = useState<"builtin" | "loaded" | "both">("builtin");
  const d: Snapshot = useMemo(() => (!loaded || source === "builtin" ? builtIn : source === "loaded" ? loaded.snapshot : merge([builtIn, loaded.snapshot])), [builtIn, loaded, source]);
  const [page, arg] = useRoute();
  const [qIn, setQIn] = useState("");
  const q = useDeferredValue(qIn.trim().toLowerCase());
  const [dragging, setDragging] = useState(false);
  const [busy, setBusy] = useState(false);
  const fileRef = useRef<HTMLInputElement>(null), dirRef = useRef<HTMLInputElement>(null), searchRef = useRef<HTMLInputElement>(null);
  const heistName = useMemo(() => { const m = new Map(data.reference.heists.map(h => [h.id, h.name])); return (id: string) => m.get(id) || id; }, [data]);

  const load = useCallback(async (files: File[]) => {
    setBusy(true);
    try {
      const r = await loadFiles(files);
      setLoaded(r);
      setSource("loaded");
      if (!location.hash || location.hash === "#/") location.hash = "#/overview";
    } finally { setBusy(false); }
  }, []);
  useEffect(() => {
    let depth = 0;
    const isFiles = (e: DragEvent) => Array.from(e.dataTransfer?.types || []).includes("Files");
    const enter = (e: DragEvent) => { if (!isFiles(e)) return; e.preventDefault(); depth++; setDragging(true); };
    const leave = () => { depth = Math.max(0, depth - 1); if (!depth) setDragging(false); };
    const over = (e: DragEvent) => { if (isFiles(e)) e.preventDefault(); };
    const drop = async (e: DragEvent) => { if (!isFiles(e)) return; e.preventDefault(); depth = 0; setDragging(false); load(await filesFromDrop(e.dataTransfer!)); };
    const key = (e: KeyboardEvent) => {
      if ((e.key === "/" && !(e.target as HTMLElement).matches("input, textarea")) || ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k")) {
        e.preventDefault(); searchRef.current?.focus(); searchRef.current?.select();
      }
    };
    window.addEventListener("dragenter", enter); window.addEventListener("dragleave", leave);
    window.addEventListener("dragover", over); window.addEventListener("drop", drop); window.addEventListener("keydown", key);
    return () => {
      window.removeEventListener("dragenter", enter); window.removeEventListener("dragleave", leave);
      window.removeEventListener("dragover", over); window.removeEventListener("drop", drop); window.removeEventListener("keydown", key);
    };
  }, [load]);
  useEffect(() => { setQIn(""); }, [page]);

  const ctx: Ctx = { d, data, q, heistName, arg };
  let body: ReactNode;
  switch (page) {
    case "events": body = arg ? <EventPage ctx={ctx} /> : <EventsPage ctx={ctx} />; break;
    case "functions": body = <FunctionsPage ctx={ctx} />; break;
    case "fn": body = <FnPage ctx={ctx} />; break;
    case "heists": body = arg ? <HeistPage ctx={ctx} /> : <HeistsPage ctx={ctx} />; break;
    case "missions": body = arg ? <MissionPage ctx={ctx} /> : <MissionsPage ctx={ctx} />; break;
    case "lookups": body = <LookupsPage ctx={ctx} />; break;
    case "achievements": body = <AchievementsPage ctx={ctx} />; break;
    case "all": body = <AllFunctionsPage ctx={ctx} />; break;
    default: body = <Overview ctx={ctx} loaded={loaded} pick={() => dirRef.current?.click()} />;
  }
  const searchable = page !== "overview" && !(page === "fn" || ((page === "events" || page === "missions") && arg));
  return (
    <div className="wiki">
      <header className="top">
        <h1>PD3 <span>Modding</span> Wiki</h1>
        <nav className="tabs">
          {TABS.map(([id, label]) => <a key={id} href={href(id)} className={page === id || (id === "functions" && page === "fn") ? "on" : ""}>{label}</a>)}
        </nav>
        <input ref={searchRef} className="search" type="search" placeholder={searchable ? "Filter this page…  ( / )" : "Search…  ( / )"} value={qIn}
          onChange={e => setQIn(e.target.value)} onKeyDown={e => {
            if (e.key === "Escape") setQIn("");
            if (e.key === "Enter" && !searchable && qIn.trim()) { location.hash = href("functions"); setTimeout(() => setQIn(qIn)); }
          }} />
        <div className="source">
          {loaded ? (
            <select value={source} onChange={e => setSource(e.target.value as typeof source)} title="Which data the pages show">
              <option value="loaded">Your files ({loaded.used.length})</option>
              <option value="builtin">Built-in data</option>
              <option value="both">Both added up</option>
            </select>
          ) : <span className="dim">built-in data</span>}
          <button onClick={() => dirRef.current?.click()} disabled={busy} title="Load the mod's data/ folder (or drop it on the page)">{busy ? "Loading…" : "Load data folder"}</button>
          <button className="ghost" onClick={() => fileRef.current?.click()} title="Load single .lua / .txt data files">files…</button>
        </div>
        <input ref={fileRef} type="file" multiple accept=".lua,.txt" hidden onChange={e => { const f = Array.from(e.target.files || []); e.target.value = ""; if (f.length) load(f); }} />
        <input ref={dirRef} type="file" hidden {...{ webkitdirectory: "", directory: "" }} onChange={e => { const f = Array.from(e.target.files || []); e.target.value = ""; if (f.length) load(f); }} />
      </header>
      <main className="wikiMain"><ErrorBoundary resetKey={page + "/" + arg}>{body}</ErrorBoundary></main>
      {dragging && <div className="drop">Drop the data folder (or session / heist files)</div>}
    </div>
  );
}

interface Ctx { d: Snapshot; data: WikiData; q: string; heistName: (id: string) => string; arg: string }

// ------------------------------------------------------------------------------------------------ overview
function Overview({ ctx, loaded, pick }: { ctx: Ctx; loaded: LoadResult | null; pick: () => void }) {
  const { d, data, heistName } = ctx;
  const ref = data.reference;
  const nf = Object.keys(d.functions).length, classes = new Set(Object.keys(d.functions).map(classOf)).size;
  const gameEvents = ref.events.filter(e => !e.mod);
  const evSeen = gameEvents.filter(e => d.events[e.name] || e.status === "verified").length;
  const heistsSeen = new Set<string>();
  for (const m of d.missions) heistsSeen.add(m.heist);
  for (const v of Object.values(d.values.map || {})) if (v.heist && v.heist !== "?") heistsSeen.add(String(v.heist));
  const recent = [...d.missions].reverse().slice(0, 8);
  return (
    <div className="page narrow">
      <h2>PAYDAY 3 modding wiki</h2>
      <p className="lead">What the game does under the hood, collected from real play sessions with PD3Achievements: for this mod,
        for story-mission mods and any other UE4SS mod. Everything here is generated; nothing to edit by hand.</p>
      <div className="stats">
        <Stat n={d.meta.sessions} label="sessions" sub={d.meta.first ? `${d.meta.first} – ${d.meta.last}` : "no data yet"} />
        <Stat n={nf} label="game functions seen" sub={`${classes} classes`} to="functions" />
        <Stat n={evSeen} of={gameEvents.length} label="events seen / verified" to="events" />
        <Stat n={[...heistsSeen].filter(h => ref.heists.some(x => x.id === h)).length} of={ref.heists.length} label="heists seen" to="heists" />
        <Stat n={d.missions.length} label="mission timelines" to="missions" />
        <Stat n={data.achievements.length} label="achievements" to="achievements" />
      </div>
      {loaded && <div className="box">
        <h3>Loaded files</h3>
        <p>{loaded.used.length} file(s) used{loaded.skipped.length ? `, ${loaded.skipped.length} skipped` : ""}.</p>
        {loaded.skipped.length > 0 && <details><summary>Skipped</summary><ul>{loaded.skipped.map(s => <li key={s.name}><code>{s.name}</code> <span className="dim">{s.why}</span></li>)}</ul></details>}
        <details><summary>Used</summary><ul>{loaded.used.map(u => <li key={u}><code>{u}</code></li>)}</ul></details>
      </div>}
      {recent.length > 0 && <>
        <h3>Latest missions</h3>
        <table><tbody>{recent.map(m => {
          const i = d.missions.indexOf(m);
          return <tr key={i}><td>{m.date} {m.time}</td><td><L to="missions" arg={String(i)}>{heistName(m.heist)}</L></td><td className="dim">{m.timeline.length} steps</td></tr>;
        })}</tbody></table>
      </>}
      <h3>See your own data</h3>
      <p>Click <button onClick={pick}>Load data folder</button> and pick <code>Mods/PD3Achievements/data</code>, or drop that folder
        onto this page. Nothing is uploaded: the files are read in this browser only.</p>
      <h3>Add data to the built-in wiki</h3>
      <ol>
        <li>Play with PD3Achievements installed. Every heist is recorded automatically into <code>Mods/PD3Achievements/data/</code>.</li>
        <li>Copy that <code>data</code> folder to <code>wiki/data/&lt;name&gt;/</code> in the repository (copying it again later is fine: session files are never counted twice).</li>
        <li>Run <code>python3 tools/build_wiki.py</code>. Account ids and e-mail addresses are removed; check samples for player names before committing.</li>
      </ol>
      <h3>Pages</h3>
      <table><tbody>
        <tr><td><L to="events">Events</L></td><td>The mod's events: meaning, payload fields, status, the game functions behind them. Listen to them from your mod with <code>api.on(name, fn)</code>.</td></tr>
        <tr><td><L to="functions">Game functions</L></td><td>Every game function seen firing: signature, where, argument samples.</td></tr>
        <tr><td><L to="heists">Heists</L></td><td>Per heist: map folders, bag types, heist-only functions, blueprint classes, mission timelines.</td></tr>
        <tr><td><L to="lookups">Lookups</L></td><td>Raw game names → mod ids: difficulty, weapons, interactions, bags, doors, characters.</td></tr>
        <tr><td><L to="all">All functions</L></td><td>Every function the game has (from <code>functions_*.txt</code>), seen or not.</td></tr>
      </tbody></table>
    </div>
  );
}
function Stat({ n, of, label, sub, to }: { n: number; of?: number; label: string; sub?: string; to?: string }) {
  const inner = <><b>{fmtN(n)}{of !== undefined && <span className="dim"> / {of}</span>}</b><span>{label}</span>{sub && <span className="dim small">{sub}</span>}</>;
  return to ? <a className="stat" href={href(to)}>{inner}</a> : <div className="stat">{inner}</div>;
}

// ------------------------------------------------------------------------------------------------ events
function eventMaps(ctx: Ctx) {
  const used = new Map<string, number>();
  for (const a of ctx.data.achievements) used.set(a.event, (used.get(a.event) || 0) + 1);
  return used;
}
function EventsPage({ ctx }: { ctx: Ctx }) {
  const { d, data, q } = ctx;
  const used = useMemo(() => eventMaps(ctx), [data]);
  const groups = new Map<string, EventRef[]>();
  for (const e of data.reference.events) {
    if (!has(q, e.name, e.summary, e.group, ...e.fields.map(f => f.name))) continue;
    if (!groups.has(e.group)) groups.set(e.group, []);
    groups.get(e.group)!.push(e);
  }
  return (
    <div className="page">
      <h2>Events</h2>
      <p className="lead">Every event PD3Achievements emits. Another mod listens with <code>api.on(name, fn)</code> in an extension's <code>setup(api)</code>
        (EXTENSIONS.md); <code>api.events()</code> returns this reference as a table.</p>
      {[...groups.entries()].map(([g, list]) => (
        <section key={g}>
          <h3>{g}</h3>
          <table className="hover">
            <thead><tr><th>Event</th><th>Status</th><th>What</th><th className="r">Seen</th><th className="r">Achievements</th></tr></thead>
            <tbody>{list.map(e => (
              <tr key={e.name} onClick={() => (location.hash = href("events", e.name))}>
                <td><L to="events" arg={e.name}><code>{e.name}</code></L>{e.internal && <span className="badge"> internal</span>}{e.mod && <span className="badge blue"> mod</span>}</td>
                <td><Status s={e.status} /></td>
                <td>{e.summary}</td>
                <td className="r">{d.events[e.name] ? fmtN(d.events[e.name].n) : <span className="dim">–</span>}</td>
                <td className="r">{used.get(e.name) || <span className="dim">–</span>}</td>
              </tr>
            ))}</tbody>
          </table>
        </section>
      ))}
      {!groups.size && <div className="empty">No event matches “{q}”.</div>}
    </div>
  );
}
function EventPage({ ctx }: { ctx: Ctx }) {
  const { d, data, arg, heistName } = ctx;
  const e = data.reference.events.find(x => x.name === arg);
  if (!e) return <div className="empty">Unknown event <code>{arg}</code>. <L to="events">All events</L></div>;
  const obs = d.events[e.name], hooks = data.reference.hooks[e.name] || [];
  const achs = data.achievements.filter(a => a.event === e.name);
  const extra = obs ? Object.keys(obs.fields).filter(k => !e.fields.some(f => f.name === k)) : [];
  return (
    <div className="page narrow">
      <p className="crumbs"><L to="events">Events</L> › {e.group}</p>
      <h2><code>{e.name}</code> <Status s={e.status} /></h2>
      <p className="lead">{e.summary}</p>
      <dl className="kv">
        {e.when && <><dt>When</dt><dd>{e.when}</dd></>}
        {e.derived && <><dt>Derived from</dt><dd><L to="events" arg={e.derived}><code>{e.derived}</code></L> (computed, no own hook)</dd></>}
        {e.hint && <><dt>To record it</dt><dd>{e.hint}</dd></>}
        <dt>Seen</dt><dd>{obs ? <>{fmtN(obs.n)} times: <Heists heists={obs.heists} name={heistName} max={8} /></> : <span className="dim">not yet</span>}</dd>
        <dt>Listen</dt><dd><code>{`api.on("${e.name}", function(p) ... end)`}</code></dd>
      </dl>
      <h3>Payload</h3>
      {e.fields.length || extra.length ? <table>
        <thead><tr><th>Field</th><th>Type</th><th>Meaning</th><th>Seen values</th></tr></thead>
        <tbody>
          {e.fields.map(f => <tr key={f.name}>
            <td><code>{f.name}</code>{!f.verified && <span className="badge orange" title="a guess, not checked in-game">?</span>}</td>
            <td className="dim">{f.type}</td><td>{f.desc}</td>
            <td>{obs?.fields[f.name] ? obs.fields[f.name].values.map(v => <code key={v} className="val">{v}</code>) : <span className="dim">–</span>}</td>
          </tr>)}
          {extra.map(k => <tr key={k}><td><code>{k}</code> <span className="badge red">undocumented</span></td><td className="dim">{Object.keys(obs!.fields[k].types).join(", ")}</td><td className="dim">seen in-game, missing in game/events.lua</td>
            <td>{obs!.fields[k].values.map(v => <code key={v} className="val">{v}</code>)}</td></tr>)}
        </tbody>
      </table> : <p className="dim">No payload.</p>}
      <h3>Game functions behind it</h3>
      {hooks.length ? <ul>{hooks.map(p => <li key={p}><L to="fn" arg={p}><code>{p}</code></L> {d.functions[p] ? <span className="dim">fired {fmtN(d.functions[p].n)}×</span> : <span className="dim">not seen yet</span>}</li>)}</ul>
        : <p className="dim">{e.derived ? "None (derived event)." : e.mod ? "None (emitted by the mod itself)." : "No game function known yet."}</p>}
      <h3>Achievements using it ({achs.length})</h3>
      {achs.length ? <table><tbody>{achs.slice(0, 200).map(a => <tr key={a.id}><td><code>{a.id}</code></td><td>{a.name}</td><td className="dim">{a.description}</td></tr>)}</tbody></table> : <p className="dim">None.</p>}
    </div>
  );
}

// ------------------------------------------------------------------------------------------------ functions
type Src = "all" | "hook" | "catalog" | "trace";
function FunctionsPage({ ctx }: { ctx: Ctx }) {
  const { d, q, heistName } = ctx;
  const [src, setSrc] = useState<Src>("all");
  const [heist, setHeist] = useState("");
  const [sort, setSort] = useState<"rare" | "often" | "name">("rare");
  const [onlyHeist, setOnlyHeist] = useState(false);
  const heists = useMemo(() => { const s = new Set<string>(); for (const f of Object.values(d.functions)) for (const h of Object.keys(f.heists)) s.add(h); return [...s].sort(); }, [d]);
  const rows = useMemo(() => {
    const out: [string, Fn][] = [];
    for (const [p, f] of Object.entries(d.functions)) {
      if (src !== "all" && !f.src[src]) continue;
      if (heist && !f.heists[heist]) continue;
      if (onlyHeist) { const hs = Object.keys(f.heists).filter(h => h !== "menu"); if (hs.length !== 1 || f.heists.menu) continue; }
      if (!has(q, p, signature(p, f), ...f.samples.map(sampleText))) continue;
      out.push([p, f]);
    }
    out.sort(sort === "name" ? (a, b) => a[0].localeCompare(b[0]) : sort === "often" ? (a, b) => b[1].n - a[1].n : (a, b) => a[1].n - b[1].n || a[0].localeCompare(b[0]));
    return out;
  }, [d, src, heist, onlyHeist, q, sort]);
  return (
    <div className="page">
      <h2>Game functions <span className="dim">({fmtN(rows.length)})</span></h2>
      <p className="lead">Every game function seen firing in a play session (mod hooks, automatic catalogue, F3 trace). Rare ones are the interesting ones: they fire on specific moments.</p>
      <div className="filters">
        <select value={src} onChange={e => setSrc(e.target.value as Src)}><option value="all">all sources</option><option value="catalog">catalogue</option><option value="hook">mod hooks</option><option value="trace">F3 trace</option></select>
        <select value={heist} onChange={e => setHeist(e.target.value)}><option value="">all heists</option>{heists.map(h => <option key={h} value={h}>{h === "menu" ? "menu" : heistName(h)}</option>)}</select>
        <select value={sort} onChange={e => setSort(e.target.value as typeof sort)}><option value="rare">rarest first</option><option value="often">most calls first</option><option value="name">by name</option></select>
        <label><input type="checkbox" checked={onlyHeist} onChange={e => setOnlyHeist(e.target.checked)} /> only seen in one heist</label>
      </div>
      <table className="hover fns">
        <thead><tr><th>Function</th><th>Class</th><th className="r">Calls</th><th>Where</th><th>Sample</th></tr></thead>
        <tbody><More items={rows} render={([p, f]) => (
          <tr key={p} onClick={() => (location.hash = href("fn", p))}>
            <td><L to="fn" arg={p}><code>{fnName(p)}</code></L>{f.src.hook && <span className="badge green">hook</span>}</td>
            <td className="dim">{moduleOf(p) !== "Starbreeze" && <>{moduleOf(p)} · </>}{classOf(p)}</td>
            <td className="r">{fmtN(f.n)}</td>
            <td><Heists heists={f.heists} name={heistName} max={3} /></td>
            <td className="sample">{sampleText(f.samples[0])}</td>
          </tr>
        )} /></tbody>
      </table>
      {!rows.length && <div className="empty">{Object.keys(d.functions).length ? "Nothing matches." : "No data yet: load your data folder (top right)."}</div>}
    </div>
  );
}
function FnPage({ ctx }: { ctx: Ctx }) {
  const { d, data, arg, heistName } = ctx;
  const f = d.functions[arg];
  const events = Object.entries(data.reference.hooks).filter(([, ps]) => ps.includes(arg)).map(([e]) => e);
  return (
    <div className="page narrow">
      <p className="crumbs"><L to="functions">Game functions</L> › {classOf(arg)}</p>
      <h2><code>{signature(arg, f)}</code></h2>
      <p><code className="path">{arg}</code> <Copy text={arg} /></p>
      {events.length > 0 && <p>Hooked by the mod for {events.map((e, i) => <span key={e}>{i ? ", " : ""}<L to="events" arg={e}><code>{e}</code></L></span>)}.</p>}
      {!f ? <p className="dim">Not seen firing in this data.</p> : <>
        <dl className="kv">
          <dt>Calls</dt><dd>{fmtN(f.n)}</dd>
          <dt>Recorded by</dt><dd>{Object.keys(f.src).join(", ")}</dd>
          <dt>First / last</dt><dd>{f.first || "?"} / {f.last || "?"}</dd>
          <dt>Parameters</dt><dd>{f.params ? (f.params.length ? f.params.map(p => <div key={p.name}><code>{p.ret ? "return" : p.name}</code> <span className="dim">{p.type}{p.out ? " (out)" : ""}</span></div>) : "none") : <span className="dim">unknown (reflection did not work)</span>}</dd>
        </dl>
        <h3>Where</h3>
        <table><tbody>{Object.entries(f.heists).sort((a, b) => b[1] - a[1]).map(([h, n]) => <tr key={h}><td>{h === "menu" ? "menu" : <L to="heists" arg={h}>{heistName(h)}</L>}</td><td className="r">{fmtN(n)}</td></tr>)}</tbody></table>
        <h3>Samples</h3>
        <table>
          <thead><tr><th>Heist</th><th>Time</th><th>Arguments</th></tr></thead>
          <tbody>{f.samples.map((s, i) => <tr key={i}>
            <td>{s.heist && s.heist !== "menu" && s.heist !== "?" ? <L to="heists" arg={s.heist}>{heistName(s.heist)}</L> : s.heist}</td>
            <td className="dim">{fmtT(s.t)}</td>
            <td>{s.raw ? <code>{s.raw}</code> : <div className="args">{Object.entries(s.args || {}).sort(([a], [b]) => (a === "self" ? -1 : b === "self" ? 1 : a.localeCompare(b))).map(([k, v]) => <div key={k}><span className="dim">{k}</span> <code>{v}</code></div>)}</div>}</td>
          </tr>)}</tbody>
        </table>
      </>}
      <h3>Hook it from Lua</h3>
      <pre>{`RegisterHook("${arg}", function(self, ...)\n    -- self:get() is the ${classOf(arg)}\nend)`}</pre>
    </div>
  );
}

// ------------------------------------------------------------------------------------------------ heists + missions
function HeistsPage({ ctx }: { ctx: Ctx }) {
  const { d, data, q } = ctx;
  const missions = new Map<string, number>();
  for (const m of d.missions) missions.set(m.heist, (missions.get(m.heist) || 0) + 1);
  const calls = new Map<string, number>();
  for (const f of Object.values(d.functions)) for (const [h, n] of Object.entries(f.heists)) calls.set(h, (calls.get(h) || 0) + n);
  const known = new Set(data.reference.heists.map(h => h.id));
  const unknown = [...new Set([...missions.keys(), ...calls.keys()])].filter(h => h !== "menu" && !known.has(h));
  return (
    <div className="page">
      <h2>Heists</h2>
      <div className="cards">
        {data.reference.heists.filter(h => has(q, h.id, h.name, ...h.maps)).map(h => (
          <a key={h.id} className={`card ${calls.get(h.id) ? "" : "unseen"}`} href={href("heists", h.id)}>
            <b>{h.name}</b>
            <span className="dim small">{h.maps.join(", ")}</span>
            <span className="small">{calls.get(h.id) ? `${fmtN(calls.get(h.id)!)} calls · ${missions.get(h.id) || 0} missions` : "not recorded yet"}{d.classes[h.id] ? ` · ${d.classes[h.id].length} classes` : ""}</span>
          </a>
        ))}
        {unknown.filter(h => has(q, h)).map(h => <a key={h} className="card" href={href("heists", h)}><b>{h}</b><span className="small orange">not in the heist list (new map?)</span></a>)}
      </div>
    </div>
  );
}
function HeistPage({ ctx }: { ctx: Ctx }) {
  const { d, data, arg, heistName } = ctx;
  const h = data.reference.heists.find(x => x.id === arg);
  const [cq, setCq] = useState("");
  const missions = d.missions.map((m, i) => [m, i] as const).filter(([m]) => m.heist === arg);
  const only = Object.entries(d.functions).filter(([, f]) => { const hs = Object.keys(f.heists).filter(x => x !== "menu"); return hs.length === 1 && hs[0] === arg && !f.heists.menu; }).sort((a, b) => a[1].n - b[1].n);
  const vals = (kind: string) => Object.entries(d.values[kind] || {}).filter(([, v]) => v.heist === arg);
  const achs = data.achievements.filter(a => a.category === "Heist: " + (h?.name ?? arg));
  const classes = (d.classes[arg] || []).filter(c => has(cq.toLowerCase(), c));
  return (
    <div className="page narrow">
      <p className="crumbs"><L to="heists">Heists</L></p>
      <h2>{heistName(arg)} <span className="dim mono small">{arg}</span></h2>
      {h && <p>Map folders: {h.maps.map(m => <code key={m} className="val">{m}</code>)}</p>}
      <h3>Missions ({missions.length})</h3>
      {missions.length ? <table className="hover"><tbody>{missions.map(([m, i]) => <tr key={i} onClick={() => (location.hash = href("missions", String(i)))}><td><L to="missions" arg={String(i)}>{m.date} {m.time}</L></td><td className="dim">{m.timeline.length} steps</td><td className="dim">{m.source}</td></tr>)}</tbody></table> : <p className="dim">None recorded yet.</p>}
      <h3>Functions only seen here ({only.length})</h3>
      {only.length ? <table className="hover"><tbody>{only.slice(0, 300).map(([p, f]) => <tr key={p} onClick={() => (location.hash = href("fn", p))}><td><L to="fn" arg={p}><code>{classOf(p)}:{fnName(p)}</code></L></td><td className="r">{fmtN(f.n)}</td><td className="sample">{sampleText(f.samples[0])}</td></tr>)}</tbody></table> : <p className="dim">None yet.</p>}
      {(["bag", "character", "door", "interaction", "map"] as const).map(kind => {
        const v = vals(kind);
        return v.length ? <section key={kind}><h3>{kind === "bag" ? "Loot bag types" : kind === "character" ? "Characters that died" : kind[0].toUpperCase() + kind.slice(1) + "s"}</h3>
          <table><tbody>{v.map(([k, x]) => <tr key={k}><td><code>{String(x.bag ?? k)}</code></td><td className="dim">{["kind", "type"].map(f => x[f] ? String(x[f]) + " " : "")}</td><td className="r">{fmtN(Number(x.n) || 0)}</td></tr>)}</tbody></table></section> : null;
      })}
      <h3>Blueprint classes loaded ({d.classes[arg]?.length ?? 0})</h3>
      {d.classes[arg] ? <>
        <input type="search" placeholder="Filter classes… (e.g. Mason, Sprinkler, Vault)" value={cq} onChange={e => setCq(e.target.value)} className="search" />
        <div className="classList">{classes.slice(0, 2000).map(c => <code key={c}>{c}</code>)}</div>
      </> : <p className="dim">From <code>classes_{arg}.txt</code>, written the first time the heist loads with the mod installed.</p>}
      {achs.length > 0 && <><h3>Achievements ({achs.length})</h3><table><tbody>{achs.map(a => <tr key={a.id}><td>{a.name}</td><td className="dim">{a.description}</td></tr>)}</tbody></table></>}
    </div>
  );
}
function MissionsPage({ ctx }: { ctx: Ctx }) {
  const { d, q, heistName } = ctx;
  const list = d.missions.map((m, i) => [m, i] as const).filter(([m]) => has(q, m.heist, heistName(m.heist), m.date, m.source)).reverse();
  return (
    <div className="page narrow">
      <h2>Missions <span className="dim">({list.length})</span></h2>
      <p className="lead">The order in which things first happened in a mission: the raw material for story missions.</p>
      <table className="hover">
        <thead><tr><th>When</th><th>Heist</th><th className="r">Steps</th><th>File</th></tr></thead>
        <tbody>{list.map(([m, i]) => <tr key={i} onClick={() => (location.hash = href("missions", String(i)))}>
          <td><L to="missions" arg={String(i)}>{m.date} {m.time}</L></td><td>{heistName(m.heist)}</td><td className="r">{m.timeline.length}</td><td className="dim">{m.source}</td>
        </tr>)}</tbody>
      </table>
      {!list.length && <div className="empty">No missions recorded yet.</div>}
    </div>
  );
}
function MissionPage({ ctx }: { ctx: Ctx }) {
  const { d, arg, heistName } = ctx;
  const m = d.missions[Number(arg)];
  const [fq, setFq] = useState("");
  if (!m) return <div className="empty">Unknown mission. <L to="missions">All missions</L></div>;
  const steps = m.timeline.filter(s => has(fq.toLowerCase(), s.what));
  return (
    <div className="page narrow">
      <p className="crumbs"><L to="missions">Missions</L></p>
      <h2><L to="heists" arg={m.heist}>{heistName(m.heist)}</L> <span className="dim small">{m.date} {m.time}{m.map ? ` · ${m.map}` : ""}</span></h2>
      <input type="search" className="search" placeholder="Filter steps…" value={fq} onChange={e => setFq(e.target.value)} />
      <table className="timeline"><tbody>{steps.map((s, i) => {
        const ev = s.what.startsWith("event ") ? s.what.slice(6) : null;
        return <tr key={i}><td className="r dim">{fmtT(s.t)}</td><td>{ev ? <>event <L to="events" arg={ev}><code>{ev}</code></L></> : <L to="fn" arg={s.what}><code>{classOf(s.what)}:{fnName(s.what)}</code></L>}</td></tr>;
      })}</tbody></table>
    </div>
  );
}

// ------------------------------------------------------------------------------------------------ lookups, achievements, all functions
function LookupsPage({ ctx }: { ctx: Ctx }) {
  const { d, data, q, heistName } = ctx;
  const kinds = Object.keys(d.values).sort();
  return (
    <div className="page">
      <h2>Lookups</h2>
      <p className="lead">Raw game names the mod saw, with what they map to.</p>
      {kinds.map(kind => {
        const rows = Object.entries(d.values[kind]).filter(([k, v]) => has(q, k, ...Object.values(v).map(String))).sort((a, b) => a[0].localeCompare(b[0]));
        const cols = [...new Set(rows.flatMap(([, v]) => Object.keys(v)))].filter(c => c !== "n" && c !== "first").sort();
        return rows.length ? <section key={kind}><h3>{kind} <span className="dim">({rows.length})</span></h3>
          <table><thead><tr><th>Name</th>{cols.map(c => <th key={c}>{c}</th>)}<th className="r">Count</th><th>First seen</th></tr></thead>
            <tbody>{rows.map(([k, v]) => <tr key={k}><td><code>{k}</code></td>{cols.map(c => <td key={c}>{c === "heist" && v[c] ? heistName(String(v[c])) : v[c] === undefined ? "" : String(v[c])}</td>)}<td className="r">{fmtN(Number(v.n) || 0)}</td><td className="dim">{String(v.first ?? "")}</td></tr>)}</tbody>
          </table></section> : null;
      })}
      <h3>Weapons (mod ids)</h3>
      <table><thead><tr><th>Id</th><th>Name</th><th>Type</th></tr></thead><tbody>{data.reference.weapons.filter(w => has(q, w.id, w.name, w.cat)).map(w => <tr key={w.id}><td><code>{w.id}</code></td><td>{w.name}</td><td>{w.cat}</td></tr>)}</tbody></table>
      <h3>Interaction kinds</h3>
      <table><thead><tr><th>Kind</th><th>Object class contains</th></tr></thead><tbody>{data.reference.interactions.map(k => <tr key={k.kind}><td>{k.kind}</td><td>{k.match.map(m => <code key={m} className="val">{m}</code>)}</td></tr>)}</tbody></table>
    </div>
  );
}
function AchievementsPage({ ctx }: { ctx: Ctx }) {
  const { data, q } = ctx;
  const [cat, setCat] = useState("");
  const cats = useMemo(() => [...new Set(data.achievements.map(a => a.category))], [data]);
  const rows = data.achievements.filter(a => (!cat || a.category === cat) && has(q, a.id, a.name, a.description, a.event, a.category));
  return (
    <div className="page">
      <h2>Achievements <span className="dim">({rows.length})</span></h2>
      <p className="lead">Rename them with <code>tools/text_editor.html</code>.</p>
      <div className="filters"><select value={cat} onChange={e => setCat(e.target.value)}><option value="">all categories</option>{cats.map(c => <option key={c}>{c}</option>)}</select></div>
      <table>
        <thead><tr><th>Name</th><th>Description</th><th>Category</th><th>Event</th><th className="r">Goal</th></tr></thead>
        <tbody><More items={rows} render={a => <tr key={a.id}><td title={a.id}>{a.name}</td><td className="dim">{a.description}</td><td>{a.category}</td><td><L to="events" arg={a.event}><code>{a.event}</code></L></td><td className="r">{fmtN(a.goal)}{a.unit ? " " + a.unit : ""}</td></tr>} /></tbody>
      </table>
    </div>
  );
}
function AllFunctionsPage({ ctx }: { ctx: Ctx }) {
  const { d, q } = ctx;
  const [unseen, setUnseen] = useState(false);
  const rows = useMemo(() => d.allFunctions.filter(p => (!unseen || !d.functions[p]) && has(q, p)), [d, q, unseen]);
  return (
    <div className="page">
      <h2>All game functions <span className="dim">({fmtN(rows.length)} / {fmtN(d.allFunctions.length)})</span></h2>
      <p className="lead">Every function in <code>/Script/Starbreeze</code>, from the newest <code>functions_*.txt</code> (written when the game changes). Search here for something to hook.</p>
      <div className="filters"><label><input type="checkbox" checked={unseen} onChange={e => setUnseen(e.target.checked)} /> only never seen firing</label></div>
      {d.allFunctions.length ? <table className="hover"><tbody><More items={rows} step={500} render={p => <tr key={p} onClick={() => (location.hash = href("fn", p))}>
        <td><code>{classOf(p)}:{fnName(p)}</code></td><td className="r">{d.functions[p] ? <span className="badge green">fired {fmtN(d.functions[p].n)}×</span> : ""}</td>
      </tr>} /></tbody></table> : <div className="empty">No function list yet: load your data folder (it has a <code>functions_*.txt</code> after the first game start with the mod).</div>}
    </div>
  );
}
