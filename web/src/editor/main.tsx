import { createRoot } from "react-dom/client";
import "../shared/theme.css";
import "./editor.css";
import { embedded, type Achievement } from "../shared/data";
import { Editor } from "./Editor";
import { ErrorBoundary } from "../shared/ErrorBoundary";
import { arr } from "../shared/lua";

const data = embedded<{ achievements: Achievement[] }>();
createRoot(document.getElementById("root")!).render(
  data ? <ErrorBoundary><Editor data={arr<Achievement>(data.achievements)} /></ErrorBoundary> : <div className="empty">No achievement data in this page. Build it with <code>python3 tools/build_web.py</code>.</div>,
);
