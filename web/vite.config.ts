// Two single-file pages: `vite build --mode editor` -> dist/editor.html, `--mode wiki` -> dist/wiki.html.
// tools/build_web.py fills the __PD3_DATA__ placeholder with data from the mod and writes the final pages.
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import { viteSingleFile } from "vite-plugin-singlefile";

export default defineConfig(({ mode }) => ({
  plugins: [react(), viteSingleFile()],
  build: {
    outDir: "dist",
    emptyOutDir: false,
    rollupOptions: { input: mode === "wiki" ? "wiki.html" : "editor.html" },
  },
  test: { environment: "node" },
}));
