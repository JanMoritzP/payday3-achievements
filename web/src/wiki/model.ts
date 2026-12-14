// Collected game data (format: Mods/PD3Achievements/Scripts/game/collect.lua) + the merge of several files
// (same rules as tools/wiki.lua W.merge and tools/build_web.py pick()).
import { arr, obj, parseLua, type LuaValue } from "../shared/lua";
import type { Achievement } from "../shared/data";

export interface Param { name: string; type: string; ret?: boolean; out?: boolean }
export interface Sample { heist?: string; t?: number; args?: Record<string, string>; raw?: string }
export interface Fn {
  n: number; first?: string; last?: string; src: Record<string, boolean>; params?: Param[] | false;
  heists: Record<string, number>; samples: Sample[];
}
export interface FieldObs { n: number; types: Record<string, boolean>; values: string[] }
export interface EvObs { n: number; heists: Record<string, number>; fields: Record<string, FieldObs> }
export interface Mission { heist: string; map?: string; date?: string; time?: string; timeline: { t: number; what: string }[]; source?: string }
export interface ValueEntry { n: number; first?: string; heist?: string; [k: string]: unknown }
export interface Snapshot {
  meta: { sessions: number; first?: string; last?: string; kind?: string; heist?: string; files?: number; [k: string]: unknown };
  functions: Record<string, Fn>; events: Record<string, EvObs>; values: Record<string, Record<string, ValueEntry>>; missions: Mission[];
  classes: Record<string, string[]>;    // heist -> blueprint classes (classes_<heist>.txt)
  allFunctions: string[];               // every game function (newest functions_<time>.txt)
}

export interface EventRef {
  name: string; group: string; status: string; summary: string; when?: string; hint?: string; derived?: string;
  internal: boolean; mod: boolean; fields: { name: string; type: string; desc: string; verified: boolean }[];
}
export interface HeistRef { id: string; name: string; maps: string[]; special: { kind: string; id: string; name: string; desc?: string }[] }
export interface Reference {
  events: EventRef[]; hooks: Record<string, string[]>; heists: HeistRef[];
  weapons: { id: string; name: string; cat: string }[]; interactions: { kind: string; match: string[] }[];
}
export interface WikiData { achievements: Achievement[]; reference: Reference; collected: unknown }

export const empty = (): Snapshot => ({ meta: { sessions: 0 }, functions: {}, events: {}, values: {}, missions: [], classes: {}, allFunctions: [] });

// Normalize a decoded file / embedded JSON (empty Lua tables arrive as {} where lists are meant, and vice versa).
export function normalize(v: unknown): Snapshot {
  const o = obj<LuaValue>(v), s = empty();
  const meta = obj<LuaValue>(o.meta);
  s.meta = { ...(meta as Record<string, unknown>), sessions: Number(meta.sessions ?? 1) || 0 } as Snapshot["meta"];
  for (const [path, f0] of Object.entries(obj<LuaValue>(o.functions))) {
    const f = obj<LuaValue>(f0);
    s.functions[path] = {
      n: Number(f.n) || 0, first: f.first as string | undefined, last: f.last as string | undefined,
      src: obj<boolean>(f.src), params: f.params === false ? false : f.params ? arr<Param>(f.params) : undefined,
      heists: obj<number>(f.heists), samples: arr<LuaValue>(f.samples).map(x => {
        const smp = obj<LuaValue>(x);
        return { heist: smp.heist as string, t: smp.t as number, args: smp.args ? obj<string>(smp.args) : undefined, raw: smp.raw as string };
      }),
    };
  }
  for (const [name, e0] of Object.entries(obj<LuaValue>(o.events))) {
    const e = obj<LuaValue>(e0), fields: Record<string, FieldObs> = {};
    for (const [k, f0] of Object.entries(obj<LuaValue>(e.fields))) {
      const f = obj<LuaValue>(f0);
      fields[k] = { n: Number(f.n) || 0, types: obj<boolean>(f.types), values: arr<string>(f.values).map(String) };
    }
    s.events[name] = { n: Number(e.n) || 0, heists: obj<number>(e.heists), fields };
  }
  for (const [kind, list] of Object.entries(obj<LuaValue>(o.values))) s.values[kind] = obj<ValueEntry>(list);
  s.missions = arr<LuaValue>(o.missions).map(m0 => {
    const m = obj<LuaValue>(m0);
    return { heist: String(m.heist ?? "?"), map: m.map as string, date: m.date as string, time: m.time as string,
      timeline: arr<LuaValue>(m.timeline).map(x => { const t = obj<LuaValue>(x); return { t: Number(t.t) || 0, what: String(t.what) }; }) };
  });
  for (const [h, list] of Object.entries(obj<LuaValue>(o.classes))) s.classes[h] = arr<string>(list);
  s.allFunctions = arr<string>(o.allFunctions);
  return s;
}

const minD = (a?: string, b?: string) => (!a ? b : !b ? a : a < b ? a : b);
const maxD = (a?: string, b?: string) => (!a ? b : !b ? a : a > b ? a : b);
const add = (d: Record<string, number>, s: Record<string, number>) => { for (const [k, v] of Object.entries(s)) d[k] = (d[k] || 0) + v; };

export function merge(list: Snapshot[]): Snapshot {
  const d = empty();
  for (const s of list) {
    d.meta.sessions += s.meta.sessions || 0;
    d.meta.first = minD(d.meta.first, s.meta.first as string);
    d.meta.last = maxD(d.meta.last, s.meta.last as string);
    for (const [path, f] of Object.entries(s.functions)) {
      const m = (d.functions[path] ||= { n: 0, src: {}, heists: {}, samples: [] });
      m.n += f.n;
      Object.assign(m.src, f.src);
      if (!m.params && f.params) m.params = f.params;
      add(m.heists, f.heists);
      for (const smp of f.samples) if (m.samples.length < 12) m.samples.push(smp);
      m.first = minD(m.first, f.first); m.last = maxD(m.last, f.last);
    }
    for (const [name, e] of Object.entries(s.events)) {
      const m = (d.events[name] ||= { n: 0, heists: {}, fields: {} });
      m.n += e.n;
      add(m.heists, e.heists);
      for (const [k, f] of Object.entries(e.fields)) {
        const mf = (m.fields[k] ||= { n: 0, types: {}, values: [] });
        mf.n += f.n;
        Object.assign(mf.types, f.types);
        for (const v of f.values) if (!mf.values.includes(v) && mf.values.length < 10) mf.values.push(v);
      }
    }
    for (const [kind, entries] of Object.entries(s.values)) {
      const dk = (d.values[kind] ||= {});
      for (const [key, v] of Object.entries(entries)) {
        const m = (dk[key] ||= { ...v, n: 0 });
        m.n += Number(v.n) || 0;
      }
    }
    d.missions.push(...s.missions);
    for (const [h, l] of Object.entries(s.classes)) d.classes[h] = l;
    if (s.allFunctions.length) d.allFunctions = s.allFunctions;
  }
  d.missions.sort((a, b) => `${a.date} ${a.time}`.localeCompare(`${b.date} ${b.time}`));
  return d;
}

// ---------------------------------------------------------------------------------------------- loading files
export interface LoadResult { snapshot: Snapshot; used: string[]; skipped: { name: string; why: string }[] }
const IGNORE = new Set(["state.lua", "save.lua", "hooks_seen.lua", "texts.lua"]);

export async function loadFiles(files: File[]): Promise<LoadResult> {
  const skipped: LoadResult["skipped"] = [], used: string[] = [];
  const pathOf = (f: File) => ((f as File & { relPath?: string }).relPath || f.webkitRelativePath || f.name);
  const byFolder = new Map<string, File[]>();
  const classes: Record<string, string[]> = {};
  let allFunctions: { stamp: string; list: string[] } | null = null;
  for (const f of files) {
    const p = pathOf(f), name = f.name;
    if (/\.txt$/i.test(name)) {
      const cm = /^classes_(.+)\.txt$/i.exec(name), fm = /^functions_(.+)\.txt$/i.exec(name);
      if (cm) { classes[cm[1]] = lines(await f.text()); used.push(p); }
      else if (fm) {
        if (!allFunctions || fm[1] > allFunctions.stamp) allFunctions = { stamp: fm[1], list: lines(await f.text()) };
        used.push(p);
      }
      continue;
    }
    if (!/\.lua$/i.test(name)) continue;
    if (/\.2\.lua$/i.test(name) || IGNORE.has(name)) { skipped.push({ name: p, why: "not collected data (backup copy / settings)" }); continue; }
    const dir = p.includes("/") ? p.slice(0, p.lastIndexOf("/")) : "";
    if (!byFolder.has(dir)) byFolder.set(dir, []);
    byFolder.get(dir)!.push(f);
  }
  const snaps: Snapshot[] = [];
  for (const list of byFolder.values()) {
    // per folder (= one install): session files add up; heist files and collected.lua repeat the same data
    const sessions = list.filter(f => f.name.startsWith("session_")), heists = list.filter(f => f.name.startsWith("heist_"));
    const chosen = sessions.length ? sessions : heists.length ? heists : list;
    for (const f of list) if (!chosen.includes(f)) skipped.push({ name: pathOf(f), why: "same data as the session files" });
    for (const f of chosen) {
      try {
        const v = parseLua(await f.text());
        const o = obj<LuaValue>(v);
        if (!o.functions && !o.events && !o.meta) { skipped.push({ name: pathOf(f), why: "not a collected-data file" }); continue; }
        const s = normalize(v);
        for (const m of s.missions) m.source = f.name;
        snaps.push(s);
        used.push(pathOf(f));
      } catch (e) {
        skipped.push({ name: pathOf(f), why: "could not be read: " + (e as Error).message });
      }
    }
  }
  const snapshot = merge(snaps);
  snapshot.classes = { ...snapshot.classes, ...classes };
  if (allFunctions) snapshot.allFunctions = allFunctions.list;
  return { snapshot, used, skipped };
}
const lines = (t: string) => t.split(/\r?\n/).map(l => l.trim()).filter(l => l && !l.startsWith("--"));

// ---------------------------------------------------------------------------------------------- helpers
export const classOf = (path: string) => /\.([\w]+):/.exec(path)?.[1] ?? "?";
export const fnName = (path: string) => path.slice(path.lastIndexOf(":") + 1);
export const moduleOf = (path: string) => /^\/Script\/([\w]+)\./.exec(path)?.[1] ?? (path.startsWith("/Game/") ? "Game" : "?");
export function signature(path: string, f?: Fn): string {
  const fn = fnName(path);
  if (!f || !f.params) return fn + "(?)";
  let ret: string | undefined;
  const parts: string[] = [];
  for (const p of f.params) { if (p.ret) ret = p.type; else parts.push((p.out ? "out " : "") + p.type + " " + p.name); }
  return (ret ? ret + " " : "") + fn + "(" + parts.join(", ") + ")";
}
export function sampleText(s?: Sample): string {
  if (!s) return "";
  if (s.raw) return s.raw;
  const args = s.args || {};
  return Object.keys(args).filter(k => k !== "self").sort().map(k => `${k}=${args[k]}`).join("  ");
}

// The embedded reference comes from Lua: empty tables are {} where lists are meant.
export function normalizeData(raw: WikiData): WikiData {
  const r = raw.reference;
  const hooks: Record<string, string[]> = {};
  for (const [k, v] of Object.entries(obj(r.hooks))) hooks[k] = arr<string>(v);
  return {
    achievements: arr<Achievement>(raw.achievements),
    collected: raw.collected,
    reference: {
      events: arr<EventRef>(r.events).map(e => ({ ...e, fields: arr(e.fields) })),
      hooks,
      heists: arr<HeistRef>(r.heists).map(h => ({ ...h, maps: arr<string>(h.maps), special: arr(h.special) })),
      weapons: arr(r.weapons),
      interactions: arr<{ kind: string; match: string[] }>(r.interactions).map(k => ({ ...k, match: arr<string>(k.match) })),
    },
  };
}
