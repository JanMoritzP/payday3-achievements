import { describe, expect, it } from "vitest";
import { parseLua, luaString } from "./shared/lua";
import { fromLua, toLua } from "./editor/texts";
import { reducer, type State } from "./editor/store";
import { merge, normalize } from "./wiki/model";
import type { Achievement } from "./shared/data";

describe("lua parser", () => {
  it("reads the mod's pretty files", () => {
    const v = parseLua(`-- header\nreturn {\n  events = {},\n  functions = {\n    ["/Script/A.B:C"] = {n = 3, src = {catalog = true}, samples = {{args = {self = "x \\"q\\""}, heist = "menu"}}},\n  },\n  list = {"a", "b",},\n  neg = -1.5e2, big = 123456789012,\n  [1] = true,\n}\n`) as Record<string, any>;
    expect(v.functions["/Script/A.B:C"].n).toBe(3);
    expect(v.functions["/Script/A.B:C"].samples[0].args.self).toBe('x "q"');
    expect(v.list).toEqual(["a", "b"]);
    expect(v.neg).toBe(-150);
    expect(v["1"]).toBe(true);
    expect(v.events).toEqual({});
  });
  it("decodes %q escapes", () => {
    expect(parseLua('return "a\\\nb\\9c\\0d\\\\"')).toBe("a\nb\tc\0d\\");
    expect(parseLua("return { [[long\nstring]] }")).toEqual(["long\nstring"]);
  });
  it("round trips strings", () => {
    for (const s of ['plain', 'quo"te', "back\\slash", "new\nline", "ümlaut ✓"]) expect(parseLua("return " + luaString(s))).toBe(s);
  });
  it("rejects garbage", () => { expect(() => parseLua("return { a = }")).toThrow(); });
});

describe("texts.lua", () => {
  it("round trips", () => {
    const e = { a: { name: 'N "1"', description: "D\nx" }, b: { name: "only name" } };
    expect(fromLua(toLua(e))).toEqual(e);
    expect(toLua({})).toContain("return {\n}");
  });
});

describe("editor undo", () => {
  const A: Achievement[] = [{ id: "a", name: "Def", description: "D", category: "C", goal: 1, unit: "", event: "e", hidden: false }];
  const r = reducer(new Map(A.map(a => [a.id, a])));
  const s0: State = { edits: {}, orphans: {}, exportedHash: "", undo: [], redo: [], group: null };
  it("one undo step per typing session", () => {
    let s = r(s0, { type: "set", id: "a", field: "name", value: "X", group: "g1" });
    s = r(s, { type: "set", id: "a", field: "name", value: "XY", group: "g1" });
    expect(s.undo.length).toBe(1);
    s = r(s, { type: "undo" });
    expect(s.edits).toEqual({});
    s = r(s, { type: "redo" });
    expect(s.edits.a.name).toBe("XY");
  });
  it("default text or empty = no edit; typing back leaves no empty undo step", () => {
    let s = r(s0, { type: "set", id: "a", field: "name", value: "Def", group: "g" });
    expect(s).toBe(s0);
    s = r(s0, { type: "set", id: "a", field: "name", value: "X", group: "g" });
    s = r(s, { type: "set", id: "a", field: "name", value: "", group: "g" });
    expect(s.edits).toEqual({});
    expect(s.undo.length).toBe(0);
  });
  it("import keeps unknown ids", () => {
    const s = r(s0, { type: "import", edits: { a: { description: "new" }, gone: { name: "x" } } });
    expect(s.edits.a.description).toBe("new");
    expect(s.orphans.gone.name).toBe("x");
  });
});

describe("wiki merge", () => {
  it("adds sessions up", () => {
    const f = (n: number) => normalize({ meta: { sessions: 1, first: "2026-12-1" + n }, functions: { p: { n, src: { hook: true }, heists: { x: n }, samples: [] } },
      events: {}, values: { bag: { k: { n, heist: "x" } } }, missions: [{ heist: "x", date: "2026-12-1" + n, timeline: [] }] });
    const m = merge([f(1), f(2)]);
    expect(m.meta.sessions).toBe(2);
    expect(m.functions.p.n).toBe(3);
    expect(m.functions.p.heists.x).toBe(3);
    expect(m.values.bag.k.n).toBe(3);
    expect(m.missions.length).toBe(2);
    expect(m.meta.first).toBe("2026-12-11");
  });
});
