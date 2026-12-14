// Reads the Lua table files the mod writes (data/*.lua, texts.lua): `return { key = value, ... }`.
// Data only: strings, numbers, booleans, nil and tables; comments are skipped. Tables whose keys are exactly 1..n
// become arrays, everything else objects (an empty table is an empty object: use arr() / obj() when reading).
export type LuaValue = string | number | boolean | null | LuaValue[] | { [k: string]: LuaValue };

export class LuaParseError extends Error {}

export function parseLua(text: string): LuaValue {
  let i = 0;
  const n = text.length;
  const fail = (msg: string): never => {
    const line = text.slice(0, i).split("\n").length;
    throw new LuaParseError(`${msg} (line ${line})`);
  };
  const skip = () => {
    for (;;) {
      while (i < n && /\s/.test(text[i])) i++;
      if (text.startsWith("--", i)) {
        const long = /^--\[(=*)\[/.exec(text.slice(i, i + 64));
        if (long) {
          const end = text.indexOf("]" + long[1] + "]", i);
          i = end < 0 ? n : end + long[1].length + 2;
        } else {
          const nl = text.indexOf("\n", i);
          i = nl < 0 ? n : nl + 1;
        }
        continue;
      }
      return;
    }
  };
  const str = (): string => {
    const q = text[i++];
    let out = "";
    while (i < n) {
      const c = text[i++];
      if (c === q) return out;
      if (c === "\n") fail("unfinished string");
      if (c !== "\\") { out += c; continue; }
      const e = text[i++];
      switch (e) {
        case "n": out += "\n"; break;
        case "t": out += "\t"; break;
        case "r": out += "\r"; break;
        case "a": out += "\x07"; break;
        case "b": out += "\b"; break;
        case "f": out += "\f"; break;
        case "v": out += "\v"; break;
        case "\\": out += "\\"; break;
        case '"': out += '"'; break;
        case "'": out += "'"; break;
        case "\n": out += "\n"; break;   // %q writes a newline as backslash + newline
        case "\r": out += "\n"; if (text[i] === "\n") i++; break;
        case "x": out += String.fromCharCode(parseInt(text.substr(i, 2), 16)); i += 2; break;
        case "z": while (i < n && /\s/.test(text[i])) i++; break;
        case "u": {
          const m = /^\{([0-9a-fA-F]+)\}/.exec(text.slice(i, i + 12));
          if (!m) fail("bad \\u escape");
          out += String.fromCodePoint(parseInt(m![1], 16));
          i += m![0].length;
          break;
        }
        default:
          if (e >= "0" && e <= "9") {
            const m = /^\d{1,3}/.exec(text.slice(i - 1, i + 2))!;
            out += String.fromCharCode(parseInt(m[0], 10));
            i += m[0].length - 1;
          } else fail("bad escape \\" + e);
      }
    }
    return fail("unfinished string");
  };
  const longStr = (): string | null => {
    const m = /^\[(=*)\[/.exec(text.slice(i, i + 64));
    if (!m) return null;
    const close = "]" + m[1] + "]";
    let start = i + m[0].length;
    if (text[start] === "\n") start++;
    const end = text.indexOf(close, start);
    if (end < 0) fail("unfinished long string");
    i = end + close.length;
    return text.slice(start, end);
  };
  const num = (): number => {
    const m = /^-?(0[xX][0-9a-fA-F]+|(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?|inf|nan)/.exec(text.slice(i, i + 64));
    if (!m) fail("expected a value");
    i += m![0].length;
    const s = m![0];
    if (/inf$/.test(s)) return s.startsWith("-") ? -Infinity : Infinity;
    if (/nan$/.test(s)) return NaN;
    if (/0[xX]/.test(s)) return (s.startsWith("-") ? -1 : 1) * parseInt(s.replace("-", ""), 16);
    return parseFloat(s);
  };
  const ident = (): string | null => {
    const m = /^[A-Za-z_][A-Za-z0-9_]*/.exec(text.slice(i, i + 256));
    if (!m) return null;
    i += m[0].length;
    return m[0];
  };
  const value = (): LuaValue => {
    skip();
    const c = text[i];
    if (c === "{") return table();
    if (c === '"' || c === "'") return str();
    if (c === "[") { const s = longStr(); if (s !== null) return s; }
    if (c === "-" && text[i + 1] !== "-") return num();
    if (c && /[0-9.]/.test(c)) return num();
    const save = i, id = ident();
    if (id === "true") return true;
    if (id === "false") return false;
    if (id === "nil") return null;
    if (id === "math") {   // math.huge
      if (text.startsWith(".huge", i)) { i += 5; return Infinity; }
    }
    i = save;
    return fail("expected a value");
  };
  const table = (): LuaValue => {
    i++;   // {
    const obj: Record<string, LuaValue> = {};
    let pos = 1, onlyPositional = true;
    for (;;) {
      skip();
      if (text[i] === "}") { i++; break; }
      let key: string | null = null;
      if (text[i] === "[" && !/^\[=*\[/.test(text.slice(i, i + 64))) {
        i++;
        const k = value();
        skip();
        if (text[i] !== "]") fail("expected ]");
        i++; skip();
        if (text[i] !== "=") fail("expected =");
        i++;
        key = typeof k === "number" ? String(k) : String(k);
        if (typeof k !== "number" || !Number.isInteger(k)) onlyPositional = false;
      } else {
        const save = i, id = ident();
        skip();
        if (id && text[i] === "=" && text[i + 1] !== "=") { i++; key = id; onlyPositional = false; }
        else i = save;
      }
      const v = value();
      if (key === null) { key = String(pos++); }
      if (v !== null) obj[key] = v;
      skip();
      if (text[i] === "," || text[i] === ";") { i++; continue; }
      if (text[i] === "}") { i++; break; }
      fail("expected , or }");
    }
    const keys = Object.keys(obj);
    if (keys.length && (onlyPositional || keys.every(k => /^\d+$/.test(k)))) {
      const nums = keys.map(Number).sort((a, b) => a - b);
      if (nums[0] === 1 && nums[nums.length - 1] === nums.length) return nums.map(k => obj[String(k)]);
    }
    return obj;
  };
  skip();
  const save = i;
  if (ident() !== "return") i = save;
  const v = value();
  skip();
  if (i < n) fail("unexpected text after the table");
  return v;
}

// Lua string literal (for writing texts.lua).
export function luaString(s: string): string {
  return '"' + s.replace(/\\/g, "\\\\").replace(/"/g, '\\"').replace(/\n/g, "\\n").replace(/\r/g, "\\r").replace(/\0/g, "\\0") + '"';
}

export const arr = <T = LuaValue>(v: unknown): T[] => (Array.isArray(v) ? (v as T[]) : v && typeof v === "object" ? (Object.values(v) as T[]) : []);
export const obj = <T = LuaValue>(v: unknown): Record<string, T> =>
  v && typeof v === "object" ? (Array.isArray(v) ? Object.fromEntries(v.map((x, i) => [String(i + 1), x])) : (v as Record<string, T>)) : {};
