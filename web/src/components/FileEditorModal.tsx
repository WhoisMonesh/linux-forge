import { useEffect, useState } from "react";
import { api } from "../api";

interface Props {
  file: { path: string; lines: number; content: string };
  labLabel?: string;
  labFiles?: string[];
  onSelectPath?: (path: string) => void;
  onClose: () => void;
  onSaved: (path: string, content: string, lines: number) => void;
  onRecheck?: () => void;
  onToast: (msg: string) => void;
}

export function FileEditorModal({ file, labLabel, labFiles = [], onSelectPath, onClose, onSaved, onRecheck, onToast }: Props) {
  const [tab, setTab] = useState<"view" | "edit" | "diff">("view");
  const [draft, setDraft] = useState(file.content);
  const [diffText, setDiffText] = useState("");
  const [diffChanged, setDiffChanged] = useState(false);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    setDraft(file.content);
    setTab("view");
    setDiffText("");
    setDiffChanged(false);
  }, [file.path]);

  useEffect(() => {
    setDraft(file.content);
  }, [file.content]);

  const loadDiff = async () => {
    setTab("diff");
    try {
      const res = await api.systemFileDiff(file.path);
      setDiffText(res.diff);
      setDiffChanged(res.changed);
    } catch (e) {
      setDiffText(`Unable to load diff: ${(e as Error).message}`);
    }
  };

  const handleSave = async (recheck = false) => {
    setSaving(true);
    try {
      const res = await api.systemFileSave(file.path, draft);
      onSaved(file.path, draft, res.lines);
      onToast(`Saved ${file.path} (${res.lines} lines)`);
      if (recheck && onRecheck) onRecheck();
    } catch (e) {
      onToast(`Save failed: ${(e as Error).message}`);
    } finally {
      setSaving(false);
    }
  };

  const dirty = draft !== file.content;

  return (
    <div className="modal-bg" onClick={onClose}>
      <div className="modal" style={{ maxWidth: 880 }} onClick={(e) => e.stopPropagation()}>
        <div className="row" style={{ marginBottom: "0.6rem", flexWrap: "wrap", gap: "0.4rem" }}>
          <strong style={{ fontSize: 13.5 }}>File Inspector{labLabel ? ` · ${labLabel}` : ""}</strong>
          <code>{file.path}</code>
          <span className="pill">{file.lines} lines</span>
          {dirty && <span className="pill" style={{ color: "#fbbf24" }}>unsaved</span>}
          <div className="spacer" />
          <button className={`btn btn-sm ${tab === "view" ? "btn-primary" : ""}`} onClick={() => setTab("view")}>View</button>
          <button className={`btn btn-sm ${tab === "edit" ? "btn-primary" : ""}`} onClick={() => setTab("edit")}>Edit</button>
          <button className={`btn btn-sm ${tab === "diff" ? "btn-primary" : ""}`} onClick={loadDiff}>Diff vs Initial</button>
          <button className="btn btn-sm" onClick={() => { navigator.clipboard?.writeText(draft); onToast("Copied file contents"); }}>Copy</button>
          <button className="btn btn-sm" onClick={onClose}>Close</button>
        </div>

        {labFiles.length > 1 && onSelectPath && (
          <div className="row" style={{ flexWrap: "wrap", gap: "0.35rem", marginBottom: "0.6rem" }}>
            {labFiles.map((fp) => {
              const label = fp.split("/").pop() || fp;
              return (
                <button
                  key={fp}
                  className={`btn btn-sm ${fp === file.path ? "btn-primary" : ""}`}
                  style={{ fontFamily: "monospace", fontSize: 11.5 }}
                  title={fp}
                  onClick={() => onSelectPath(fp)}
                >
                  {label}
                </button>
              );
            })}
          </div>
        )}

        {tab === "view" && (
          <pre style={{ background: "#070b10", color: "#e6edf3", padding: "0.9rem", borderRadius: 8, overflow: "auto", maxHeight: "65vh", fontSize: 12.5, lineHeight: 1.5 }}>
            {file.content.split("\n").map((ln, idx) => `${String(idx + 1).padStart(3, " ")} | ${ln}`).join("\n")}
          </pre>
        )}

        {tab === "edit" && (
          <div>
            <textarea
              value={draft}
              onChange={(e) => setDraft(e.target.value)}
              spellCheck={false}
              style={{
                width: "100%",
                minHeight: "52vh",
                background: "#070b10",
                color: "#e6edf3",
                border: "1px solid rgba(148,163,184,0.25)",
                borderRadius: 8,
                padding: "0.85rem",
                fontFamily: 'ui-monospace, SFMono-Regular, "JetBrains Mono", Menlo, monospace',
                fontSize: 12.5,
                lineHeight: 1.5,
              }}
            />
            <div className="row" style={{ marginTop: "0.6rem", justifyContent: "flex-end", gap: "0.5rem" }}>
              <button className="btn btn-sm" disabled={saving || !dirty} onClick={() => handleSave(false)}>
                {saving ? "Saving..." : "Save File"}
              </button>
              {onRecheck && (
                <button className="btn btn-sm btn-primary" disabled={saving} onClick={() => handleSave(true)}>
                  Save &amp; Re-check
                </button>
              )}
            </div>
          </div>
        )}

        {tab === "diff" && (
          <div>
            <div className="row" style={{ marginBottom: "0.4rem" }}>
              <span className="pill">{diffChanged ? "Modified from initial staged state" : "Clean (matches baseline)"}</span>
            </div>
            <pre style={{ background: "#070b10", color: "#e6edf3", padding: "0.9rem", borderRadius: 8, overflow: "auto", maxHeight: "62vh", fontSize: 12.5, lineHeight: 1.5 }}>
              {diffText.split("\n").map((ln, i) => {
                const color = ln.startsWith("+") && !ln.startsWith("+++")
                  ? "#34d399"
                  : ln.startsWith("-") && !ln.startsWith("---")
                  ? "#f87171"
                  : ln.startsWith("@@")
                  ? "#60a5fa"
                  : "#cbd5e1";
                return (
                  <div key={i} style={{ color }}>{ln || " "}</div>
                );
              })}
            </pre>
          </div>
        )}
      </div>
    </div>
  );
}
