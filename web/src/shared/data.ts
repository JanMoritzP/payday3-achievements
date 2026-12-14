// Data embedded by tools/build_web.py into <script id="pd3-data" type="application/json">.
export interface Achievement {
  id: string; name: string; description: string; category: string;
  goal: number; unit: string; event: string; hidden: boolean; requires?: string[] | Record<string, string>;
}

export function embedded<T>(): T | null {
  const el = document.getElementById("pd3-data");
  if (!el || !el.textContent || el.textContent.includes("__PD3_" + "DATA__")) return null;
  try { return JSON.parse(el.textContent) as T; } catch { return null; }
}

// Read a dropped / chosen file list, including whole folders dropped from the explorer.
export async function filesFromDrop(dt: DataTransfer): Promise<File[]> {
  const out: File[] = [];
  const entries = Array.from(dt.items || []).map(it => (it as DataTransferItem & { webkitGetAsEntry?: () => FileSystemEntry | null }).webkitGetAsEntry?.()).filter(Boolean) as FileSystemEntry[];
  if (!entries.length) return Array.from(dt.files);
  const walk = async (e: FileSystemEntry, path: string): Promise<void> => {
    if (e.isFile) {
      const f = await new Promise<File>((res, rej) => (e as FileSystemFileEntry).file(res, rej));
      Object.defineProperty(f, "relPath", { value: path + f.name });
      out.push(f);
    } else if (e.isDirectory) {
      const reader = (e as FileSystemDirectoryEntry).createReader();
      for (;;) {
        const batch = await new Promise<FileSystemEntry[]>((res, rej) => reader.readEntries(res, rej));
        if (!batch.length) break;
        for (const c of batch) await walk(c, path + e.name + "/");
      }
    }
  };
  for (const e of entries) await walk(e, "");
  return out;
}

export function download(name: string, text: string) {
  const blob = new Blob([text], { type: "text/plain;charset=utf-8" });
  const a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  a.download = name;
  document.body.appendChild(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(a.href), 2000);
}
