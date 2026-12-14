// Editor state: edits per achievement, undo / redo, persisted in the browser (same key as the old page, so earlier
// edits are kept). An edit equal to the default (or empty) is removed: "no edit" = the default text.
import type { Achievement } from "../shared/data";
import type { Edits, Field } from "./texts";

export const STORE_KEY = "pd3ach-texts-v1";

export interface State {
  edits: Edits;
  orphans: Edits;          // imported ids that no longer exist: kept and exported again
  exportedHash: string;
  undo: Edits[];
  redo: Edits[];
  group: string | null;    // typing in one field during one focus = one undo step
}

export type Action =
  | { type: "set"; id: string; field: Field; value: string; group: string }
  | { type: "batch"; changes: { id: string; field: Field; value: string }[] }
  | { type: "import"; edits: Edits }
  | { type: "undo" }
  | { type: "redo" }
  | { type: "exported" }
  | { type: "endGroup" };

const MAX_UNDO = 300;

export function load(): Pick<State, "edits" | "orphans" | "exportedHash"> {
  try {
    const s = JSON.parse(localStorage.getItem(STORE_KEY) || "{}");
    return { edits: s.edits || {}, orphans: s.orphans || {}, exportedHash: s.exportedHash || "" };
  } catch {
    return { edits: {}, orphans: {}, exportedHash: "" };
  }
}
export function save(s: State) {
  try { localStorage.setItem(STORE_KEY, JSON.stringify({ edits: s.edits, orphans: s.orphans, exportedHash: s.exportedHash })); } catch { /* private mode */ }
}

function apply(edits: Edits, byId: Map<string, Achievement>, id: string, field: Field, value: string): Edits {
  const a = byId.get(id);
  if (!a) return edits;
  const cur = edits[id]?.[field];
  const remove = value === "" || value === a[field];
  if (remove ? cur === undefined : cur === value) return edits;
  const next = { ...edits };
  const e = { ...(next[id] || {}) };
  if (remove) delete e[field]; else e[field] = value;
  if (Object.keys(e).length) next[id] = e; else delete next[id];
  return next;
}
const push = (stack: Edits[], e: Edits) => (stack.length >= MAX_UNDO ? [...stack.slice(1), e] : [...stack, e]);

export function reducer(byId: Map<string, Achievement>) {
  return (s: State, a: Action): State => {
    switch (a.type) {
      case "set": {
        const edits = apply(s.edits, byId, a.id, a.field, a.value);
        if (edits === s.edits) return s;
        const newGroup = s.group !== a.group;
        // typed and then changed back (Esc, retyped): no net change, so no empty undo step
        if (!newGroup && s.undo.length && hashEdits(edits) === hashEdits(s.undo[s.undo.length - 1]))
          return { ...s, edits, group: null, undo: s.undo.slice(0, -1) };
        return { ...s, edits, group: a.group, undo: newGroup ? push(s.undo, s.edits) : s.undo, redo: [] };
      }
      case "batch": {
        let edits = s.edits;
        for (const c of a.changes) edits = apply(edits, byId, c.id, c.field, c.value);
        if (edits === s.edits) return s;
        return { ...s, edits, group: null, undo: push(s.undo, s.edits), redo: [] };
      }
      case "import": {
        let edits = s.edits;
        const orphans = { ...s.orphans };
        for (const [id, e] of Object.entries(a.edits)) {
          if (!byId.has(id)) { orphans[id] = e; continue; }
          for (const f of ["name", "description"] as Field[]) if (e[f] != null) edits = apply(edits, byId, id, f, e[f]!);
        }
        return { ...s, edits, orphans, group: null, undo: edits === s.edits ? s.undo : push(s.undo, s.edits), redo: edits === s.edits ? s.redo : [] };
      }
      case "undo": {
        if (!s.undo.length) return s;
        return { ...s, edits: s.undo[s.undo.length - 1], undo: s.undo.slice(0, -1), redo: push(s.redo, s.edits), group: null };
      }
      case "redo": {
        if (!s.redo.length) return s;
        return { ...s, edits: s.redo[s.redo.length - 1], redo: s.redo.slice(0, -1), undo: push(s.undo, s.edits), group: null };
      }
      case "exported":
        return { ...s, exportedHash: hashEdits(s.edits) };
      case "endGroup":
        return s.group === null ? s : { ...s, group: null };
    }
  };
}
export const hashEdits = (e: Edits) => JSON.stringify(Object.keys(e).sort().map(k => [k, e[k].name ?? null, e[k].description ?? null]));
