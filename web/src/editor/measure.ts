// Approximate in-game tile fit (1080p design, same numbers as ui/render.lua): text wider than the tile is clipped.
import type { Achievement } from "../shared/data";

const ctx = typeof document !== "undefined" ? document.createElement("canvas").getContext("2d") : null;
const cache = new Map<string, number>();
export function textWidth(text: string, font: string): number {
  const key = font + "|" + text;
  let w = cache.get(key);
  if (w === undefined) {
    if (!ctx) return text.length * 7;
    ctx.font = font;
    w = ctx.measureText(text).width;
    if (cache.size > 20000) cache.clear();
    cache.set(key, w);
  }
  return w;
}
export const NAME_FONT = "600 16px Segoe UI, Arial", DESC_FONT = "12px Segoe UI, Arial", TAG_FONT = "600 11px Segoe UI, Arial";
export const isHeist = (a: Achievement) => a.category.startsWith("Heist");
export const layout = (a: Achievement) => (isHeist(a) ? { inner: 296, cols: 3 } : { inner: 463, cols: 2 });
export const tagOf = (a: Achievement) => a.category.replace(/^Heist: /, "").toUpperCase();

export interface Warn { name?: string; description?: string }
export function fitWarnings(a: Achievement, name: string, desc: string): Warn {
  const w: Warn = {}, L = layout(a);
  const room = L.inner - Math.max(textWidth(tagOf(a), TAG_FONT), textWidth("UNLOCKED", TAG_FONT)) - 8;
  if (textWidth(name, NAME_FONT) > room) w.name = "clipped in the menu";
  if (textWidth(desc, DESC_FONT) > L.inner) w.description = "clipped in the menu";
  return w;
}
export const oddChars = (s: string) => /[^\x00-\xFF‘’“”–—…]/.test(s);
