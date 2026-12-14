// texts.lua in / out (the file the mod reads: { [id] = { name = "...", description = "..." } }).
import { luaString, obj, parseLua } from "../shared/lua";

export type Field = "name" | "description";
export type Edit = Partial<Record<Field, string>>;
export type Edits = Record<string, Edit>;

export function toLua(edits: Edits, today = new Date().toISOString().slice(0, 10)): string {
  const lines = Object.keys(edits).sort().map(id => {
    const e = edits[id], parts: string[] = [];
    if (e.name) parts.push("name = " + luaString(e.name));
    if (e.description) parts.push("description = " + luaString(e.description));
    return parts.length ? `  [${luaString(id)}] = { ${parts.join(", ")} },` : null;
  }).filter(Boolean);
  return `-- PD3Achievements custom achievement texts. Made with tools/text_editor.html (${today}).\n` +
    `-- Put this file into ue4ss/Mods/PD3Achievements/ (next to save.lua). Missing entries use the default text.\n` +
    `return {\n${lines.join("\n")}${lines.length ? "\n" : ""}}\n`;
}

export function fromLua(text: string): Edits {
  const out: Edits = {};
  for (const [id, v] of Object.entries(obj(parseLua(text)))) {
    const e = obj(v), r: Edit = {};
    if (typeof e.name === "string" && e.name !== "") r.name = e.name;
    if (typeof e.description === "string" && e.description !== "") r.description = e.description;
    if (Object.keys(r).length) out[id] = r;
  }
  return out;
}
