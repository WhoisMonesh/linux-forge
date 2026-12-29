import { useState } from "react";

export interface CustomLab {
  id: string;
  title: string;
  domain: string;
  ticket: string;
  path: string;
  setup: string;
  expectContains: string;
  absentText: string;
  hint: string;
  solution: string;
  createdAt: string;
}

const KEY = "lf.custom.labs.v1";

function loadLabs(): CustomLab[] {
  try {
    const arr = JSON.parse(localStorage.getItem(KEY) || "[]");
    return Array.isArray(arr) ? arr : [];
  } catch {
    return [];
  }
}

function saveLabs(labs: CustomLab[]): void {
  localStorage.setItem(KEY, JSON.stringify(labs));
}

interface Props {
  open: boolean;
  onClose: () => void;
  onToast: (msg: string) => void;
}

export function CustomLabModal({ open, onClose, onToast }: Props) {
  const [labs, setLabs] = useState<CustomLab[]>(loadLabs);
  const [title, setTitle] = useState("");
  const [domain, setDomain] = useState("Custom SRE");
  const [path, setPath] = useState("/etc/app/custom.conf");
  const [ticket, setTicket] = useState("Describe the incident symptom and acceptance criteria.");
  const [setup, setSetup] = useState("mkdir -p /etc/app\nprintf 'mode=broken\\nworkers=1\\n' > /etc/app/custom.conf");
  const [expectContains, setExpectContains] = useState("mode=production");
  const [absentText, setAbsentText] = useState("mode=broken");
  const [hint, setHint] = useState("Inspect /etc/app/custom.conf and update mode= in place.");
  const [solution, setSolution] = useState("sed -i 's|mode=broken|mode=production|g' /etc/app/custom.conf");

  if (!open) return null;

  const create = () => {
    if (!title.trim() || !path.trim()) {
      onToast("Title and target path are required");
      return;
    }
    const item: CustomLab = {
      id: `custom-${Date.now()}`,
      title: title.trim(),
      domain: domain.trim() || "Custom",
      ticket: ticket.trim(),
      path: path.trim(),
      setup,
      expectContains: expectContains.trim(),
      absentText: absentText.trim(),
      hint: hint.trim(),
      solution: solution.trim(),
      createdAt: new Date().toISOString(),
    };
    const next = [item, ...labs];
    setLabs(next);
    saveLabs(next);
    setTitle("");
    onToast(`Saved custom lab "${item.title}"`);
  };

  const remove = (id: string) => {
    const next = labs.filter((l) => l.id !== id);
    setLabs(next);
    saveLabs(next);
    onToast("Removed custom lab");
  };

  const exportJSON = () => {
    const blob = new Blob([JSON.stringify({ format: "linux-forge-custom-labs-v1", labs }, null, 2)], { type: "application/json" });
    const a = document.createElement("a");
    a.href = URL.createObjectURL(blob);
    a.download = "custom.linuxforge-lab.json";
    a.click();
    URL.revokeObjectURL(a.href);
    onToast(`Exported ${labs.length} custom lab(s)`);
  };

  const importJSON = (file: File) => {
    const r = new FileReader();
    r.onload = () => {
      try {
        const parsed = JSON.parse(String(r.result || "{}"));
        const incoming = Array.isArray(parsed.labs) ? (parsed.labs as CustomLab[]) : [];
        const seen = new Set(labs.map((l) => l.id));
        const merged = [...labs];
        let added = 0;
        for (const it of incoming) {
          if (it.id && it.title && !seen.has(it.id)) {
            merged.unshift(it);
            seen.add(it.id);
            added++;
          }
        }
        setLabs(merged);
        saveLabs(merged);
        onToast(`Imported ${added} custom lab(s)`);
      } catch {
        onToast("Invalid custom lab JSON file");
      }
    };
    r.readAsText(file);
  };

  return (
    <div className="modal-bg" onClick={onClose}>
      <div className="modal" style={{ maxWidth: 720, maxHeight: "88vh", overflow: "auto" }} onClick={(e) => e.stopPropagation()}>
        <div className="row" style={{ marginBottom: "0.75rem", flexWrap: "wrap", gap: "0.4rem" }}>
          <strong>+ Custom Lab Builder</strong>
          <span className="pill">{labs.length} saved</span>
          <div className="spacer" />
          <button className="btn btn-sm" onClick={exportJSON} disabled={labs.length === 0}>Export JSON</button>
          <label className="btn btn-sm" style={{ cursor: "pointer" }}>
            Import JSON
            <input type="file" accept="application/json" style={{ display: "none" }} onChange={(e) => e.target.files?.[0] && importJSON(e.target.files[0])} />
          </label>
          <button className="btn btn-sm" onClick={onClose}>Close</button>
        </div>

        <div style={{ display: "grid", gap: "0.5rem", marginBottom: "1rem" }}>
          <div className="row" style={{ gap: "0.5rem" }}>
            <input className="input" style={{ flex: 2 }} placeholder="Lab Title (e.g. Fix Custom Nginx Worker Limit)" value={title} onChange={(e) => setTitle(e.target.value)} />
            <input className="input" style={{ flex: 1 }} placeholder="Domain" value={domain} onChange={(e) => setDomain(e.target.value)} />
          </div>
          <input className="input" placeholder="Target Path (e.g. /etc/app/custom.conf)" value={path} onChange={(e) => setPath(e.target.value)} />
          <textarea className="input" rows={2} placeholder="Incident ticket / acceptance criteria" value={ticket} onChange={(e) => setTicket(e.target.value)} />
          <textarea className="input" rows={3} style={{ fontFamily: "ui-monospace, monospace", fontSize: 12 }} placeholder="setup.sh snippet" value={setup} onChange={(e) => setSetup(e.target.value)} />
          <div className="row" style={{ gap: "0.5rem" }}>
            <input className="input" style={{ flex: 1 }} placeholder="Expected text (present)" value={expectContains} onChange={(e) => setExpectContains(e.target.value)} />
            <input className="input" style={{ flex: 1 }} placeholder="Faulty text (must be absent)" value={absentText} onChange={(e) => setAbsentText(e.target.value)} />
          </div>
          <input className="input" placeholder="Hint" value={hint} onChange={(e) => setHint(e.target.value)} />
          <input className="input" style={{ fontFamily: "ui-monospace, monospace", fontSize: 12 }} placeholder="Solution command" value={solution} onChange={(e) => setSolution(e.target.value)} />
          <div className="row" style={{ justifyContent: "flex-end" }}>
            <button className="btn btn-sm btn-primary" onClick={create}>Save Custom Lab</button>
          </div>
        </div>

        {labs.length > 0 && (
          <div style={{ display: "grid", gap: "0.45rem" }}>
            <strong style={{ fontSize: "0.86rem" }}>Saved Custom Labs</strong>
            {labs.map((l) => (
              <div key={l.id} className="row" style={{ justifyContent: "space-between", padding: "0.45rem 0.65rem", border: "1px solid rgba(148,163,184,0.2)", borderRadius: 8 }}>
                <div>
                  <strong>{l.title}</strong> <span className="pill">{l.domain}</span>
                  <div style={{ fontSize: 12, color: "var(--muted)" }}><code>{l.path}</code> · expect <code>{l.expectContains}</code></div>
                </div>
                <div className="row" style={{ gap: "0.35rem" }}>
                  <button className="btn btn-sm" onClick={() => { navigator.clipboard?.writeText(JSON.stringify(l, null, 2)); onToast("Copied lab JSON"); }}>Copy</button>
                  <button className="btn btn-sm btn-danger" onClick={() => remove(l.id)}>Delete</button>
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
}
