import type { SearchHit } from "../api";

export interface GlobalSettings {
  showHints: boolean;
  showSolution: boolean;
  showRunSolution: boolean;
  showDocsLinks: boolean;
  showResetButtons: boolean;
  showFileInspectorBtns: boolean;
  showQuickChips: boolean;
  autoCheckAfterReset: boolean;
  compactCards: boolean;
  terminalFontSize: number;
}

interface PaletteItem {
  kind: string;
  label: string;
  action: () => void;
}

interface PaletteProps {
  open: boolean;
  query: string;
  onQuery: (q: string) => void;
  matches: PaletteItem[];
  searchHits: SearchHit[];
  totalTasks: number;
  onClose: () => void;
  onPickLab: (bankId: string) => void;
}

export function CommandPaletteModal({ open, query, onQuery, matches, searchHits, totalTasks, onClose, onPickLab }: PaletteProps) {
  if (!open) return null;
  return (
    <div className="modal-bg" onClick={onClose}>
      <div className="modal" onClick={(e) => e.stopPropagation()}>
        <div className="row" style={{ marginBottom: "0.5rem" }}>
          <strong>Command Palette</strong>
          <span className="pill">Cmd/Ctrl + K</span>
          <div className="spacer" />
          <button className="btn btn-sm" onClick={onClose}>Esc</button>
        </div>
        <input
          autoFocus
          className="input"
          style={{ width: "100%" }}
          placeholder="Jump to any track (apache, tomcat, ansible, terraform, capstone, k8s...)"
          value={query}
          onChange={(e) => onQuery(e.target.value)}
        />
        <div className="palette-list">
          {matches.map((it, idx) => (
            <button key={idx} className="palette-item" onClick={it.action}>
              <span className="pill pill-cyan">{it.kind}</span>
              <span>{it.label}</span>
            </button>
          ))}
          {searchHits.length > 0 && (
            <>
              <div style={{ fontSize: "0.74rem", color: "var(--muted)", padding: "0.45rem 0.6rem 0.2rem" }}>
                Matching Labs (across {totalTasks.toLocaleString()} unique labs)
              </div>
              {searchHits.map((h) => (
                <button key={`${h.bankId}/${h.id}`} className="palette-item" onClick={() => { onPickLab(h.bankId); onClose(); }}>
                  <span className="pill pill-green">{h.bankId}/{h.id}</span>
                  <span>{h.title}</span>
                </button>
              ))}
            </>
          )}
        </div>
      </div>
    </div>
  );
}

interface SettingsProps {
  open: boolean;
  settings: GlobalSettings;
  defaults: GlobalSettings;
  strictExam: GlobalSettings;
  theme: "dark" | "light";
  onUpdate: <K extends keyof GlobalSettings>(key: K, val: GlobalSettings[K]) => void;
  onReplace: (s: GlobalSettings) => void;
  onTheme: (t: "dark" | "light") => void;
  onToast: (msg: string) => void;
  onClose: () => void;
}

export function SettingsModal({ open, settings, defaults, strictExam, theme, onUpdate, onReplace, onTheme, onToast, onClose }: SettingsProps) {
  if (!open) return null;

  const exportStudyData = () => {
    const notes: Record<string, string> = {};
    for (let i = 0; i < localStorage.length; i++) {
      const k = localStorage.key(i);
      if (k && (k.startsWith("lf.note.") || k.startsWith("lf.bookmarks"))) {
        notes[k] = localStorage.getItem(k) || "";
      }
    }
    const blob = new Blob([JSON.stringify({ exportedAt: new Date().toISOString(), notes }, null, 2)], { type: "application/json" });
    const a = document.createElement("a");
    a.href = URL.createObjectURL(blob);
    a.download = "linux-forge-notes-bookmarks.json";
    a.click();
    URL.revokeObjectURL(a.href);
    onToast(`Exported ${Object.keys(notes).length} notes/bookmark keys`);
  };

  const importStudyData = (file: File) => {
    const reader = new FileReader();
    reader.onload = () => {
      try {
        const parsed = JSON.parse(String(reader.result || "{}"));
        const notes = (parsed.notes || {}) as Record<string, string>;
        let count = 0;
        for (const [k, v] of Object.entries(notes)) {
          if (k.startsWith("lf.note.") || k.startsWith("lf.bookmarks")) {
            localStorage.setItem(k, String(v));
            count++;
          }
        }
        onToast(`Imported ${count} notes/bookmarks`);
      } catch {
        onToast("Invalid notes/bookmarks JSON file");
      }
    };
    reader.readAsText(file);
  };

  return (
    <div className="modal-bg" onClick={onClose}>
      <div className="modal" style={{ maxWidth: 560 }} onClick={(e) => e.stopPropagation()}>
        <div className="row" style={{ marginBottom: "0.75rem" }}>
          <strong>⚙ Settings &amp; Customization</strong>
          <div className="spacer" />
          <button className="btn btn-sm" onClick={onClose}>Close</button>
        </div>
        <div className="row" style={{ marginBottom: "0.9rem", flexWrap: "wrap", gap: "0.5rem" }}>
          <button className="btn btn-sm btn-primary" onClick={() => { onReplace(defaults); onToast("Applied Guided Practice preset"); }}>
            Guided Practice Preset
          </button>
          <button className="btn btn-sm" onClick={() => { onReplace(strictExam); onToast("Applied Strict Exam preset"); }}>
            Strict Exam Preset
          </button>
          <div className="spacer" />
          <button className="btn btn-sm btn-ghost" onClick={() => { onReplace(defaults); onTheme("dark"); onToast("Settings reset"); }}>
            Reset Defaults
          </button>
        </div>
        <div style={{ display: "flex", flexDirection: "column", gap: "0.5rem" }}>
          {([
            ["showHints", "Show Hint button & progressive hints"],
            ["showSolution", "Show Solution button & answer key"],
            ["showRunSolution", "Show Run & Verify / Run in Terminal buttons"],
            ["showDocsLinks", "Show external documentation links"],
            ["showResetButtons", "Show Reset Task & Reset Sandbox buttons"],
            ["showFileInspectorBtns", "Show Inspect File & cat in term buttons"],
            ["showQuickChips", "Show terminal quick-action chips"],
            ["autoCheckAfterReset", "Auto re-check task after Reset Task"],
            ["compactCards", "Compact track cards on dashboard"],
          ] as [keyof GlobalSettings, string][]).map(([key, label]) => (
            <label key={key} className="row" style={{ cursor: "pointer", padding: "0.35rem 0.5rem", borderRadius: 6, background: "rgba(148,163,184,0.06)" }}>
              <input type="checkbox" checked={Boolean(settings[key])} onChange={(e) => onUpdate(key, e.target.checked as GlobalSettings[typeof key])} />
              <span style={{ fontSize: "0.88rem" }}>{label}</span>
            </label>
          ))}
          <label className="row" style={{ padding: "0.45rem 0.5rem", borderRadius: 6, background: "rgba(148,163,184,0.06)" }}>
            <span style={{ fontSize: "0.88rem" }}>Terminal Font Size</span>
            <div className="spacer" />
            <input type="range" min={11} max={18} step={0.5} value={settings.terminalFontSize} onChange={(e) => onUpdate("terminalFontSize", Number(e.target.value))} />
            <code style={{ minWidth: 42, textAlign: "right" }}>{settings.terminalFontSize}px</code>
          </label>
          <label className="row" style={{ padding: "0.45rem 0.5rem", borderRadius: 6, background: "rgba(148,163,184,0.06)" }}>
            <span style={{ fontSize: "0.88rem" }}>Color Theme</span>
            <div className="spacer" />
            <button className="btn btn-sm" onClick={() => onTheme(theme === "dark" ? "light" : "dark")}>
              {theme === "dark" ? "Dark (switch to Light)" : "Light (switch to Dark)"}
            </button>
          </label>
        </div>
        <div className="row" style={{ marginTop: "0.8rem", gap: "0.5rem", flexWrap: "wrap" }}>
          <button className="btn btn-sm btn-primary" onClick={() => { onClose(); window.dispatchEvent(new Event("lf-check-updates")); }}>
            Check for Updates
          </button>
          <button className="btn btn-sm" onClick={exportStudyData}>Export Notes &amp; Bookmarks</button>
          <label className="btn btn-sm" style={{ cursor: "pointer" }}>
            Import Notes JSON
            <input type="file" accept="application/json" style={{ display: "none" }} onChange={(e) => e.target.files?.[0] && importStudyData(e.target.files[0])} />
          </label>
        </div>
        <div style={{ marginTop: "0.65rem", fontSize: "0.76rem", color: "var(--muted)" }}>
          All preferences, notes &amp; bookmarks persist locally in your browser (<code>localStorage</code>).
        </div>
      </div>
    </div>
  );
}
