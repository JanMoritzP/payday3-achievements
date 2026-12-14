import { createRoot } from "react-dom/client";
import "../shared/theme.css";
import "./wiki.css";
import { embedded } from "../shared/data";
import { normalizeData, type WikiData } from "./model";

import { Wiki } from "./Wiki";

const raw = embedded<WikiData>();
const data = raw && normalizeData(raw);
createRoot(document.getElementById("root")!).render(
  data ? <Wiki data={data} /> : <div className="empty">No wiki data in this page. Build it with <code>python3 tools/build_web.py</code>.</div>,
);
