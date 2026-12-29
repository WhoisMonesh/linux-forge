import { useEffect, useRef, useState } from "react";
import { api, type UpdateStatus } from "./api";
import { applyWasmUpdate, checkWasmUpdate, isWasmMode } from "./otaWasm";

export function UpdateBanner() {
  const [status, setStatus] = useState<UpdateStatus | null>(null);
  const [open, setOpen] = useState(false);
  const [applying, setApplying] = useState(false);
  const [msg, setMsg] = useState("");
  const [manualCmd, setManualCmd] = useState("");
  const seenCommitRef = useRef<string>("");

  const poll = async () => {
    try {
      const st = isWasmMode() ? await checkWasmUpdate() : await api.updateStatus();
      if (!st) return;
      setStatus(st);
      if (st.updateAvailable && st.latestCommit && st.latestCommit !== st.dismissedCommit && st.latestCommit !== seenCommitRef.current) {
        const localDismiss = localStorage.getItem("lf.dismissedCommit");
        if (localDismiss !== st.latestCommit) {
          seenCommitRef.current = st.latestCommit;
          setOpen(true);
        }
      }
    } catch {
      // Offline or restarting
    }
  };

  useEffect(() => {
    poll();
    const t = setInterval(poll, 120000);
    return () => clearInterval(t);
  }, []);

  const handleDismiss = async () => {
    setOpen(false);
    if (status?.latestCommit) {
      localStorage.setItem("lf.dismissedCommit", status.latestCommit);
      if (!isWasmMode()) {
        api.updateDismiss(status.latestCommit).catch(() => {});
      }
    }
  };

  const handleApply = async () => {
    setApplying(true);
    setMsg("Applying update...");
    setManualCmd("");
    if (isWasmMode()) {
      await applyWasmUpdate();
      return;
    }
    try {
      const res = await api.updateApply();
      setMsg(res.message);
      if (res.manualCommand) {
        setManualCmd(res.manualCommand);
        setApplying(false);
        return;
      }
      if (res.restarting) {
        const wait = async () => {
          for (let i = 0; i < 30; i++) {
            await new Promise((r) => setTimeout(r, 1500));
            try {
              const r = await fetch("/healthz", { cache: "no-store" });
              if (r.ok) {
                window.location.reload();
                return;
              }
            } catch {
              // still restarting
            }
          }
          setApplying(false);
        };
        wait();
      } else {
        setApplying(false);
      }
    } catch (e) {
      setMsg(`Update failed: ${(e as Error).message}`);
      setApplying(false);
    }
  };

  if (!status?.updateAvailable || !open) return null;

  return (
    <div className="modal-bg" onClick={handleDismiss}>
      <div className="modal" style={{ maxWidth: 560 }} onClick={(e) => e.stopPropagation()}>
        <div className="row" style={{ marginBottom: "0.6rem" }}>
          <span className="pill pill-green">{isWasmMode() ? "WASM NIGHTLY" : "NEW UPDATE"}</span>
          <strong>New Version Available</strong>
          <div className="spacer" />
          <button className="btn btn-sm btn-ghost" onClick={handleDismiss}>Later</button>
        </div>
        <p style={{ fontSize: "0.86rem", color: "var(--text-2)", margin: "0 0 0.6rem" }}>
          Channel <code>{status.channel}</code>: <code>{status.currentCommit}</code> → <code>{status.latestCommit}</code> (v{status.version})
        </p>
        {status.changelog && status.changelog.length > 0 && (
          <div style={{ background: "rgba(15,23,42,0.55)", borderRadius: 8, padding: "0.6rem 0.75rem", marginBottom: "0.75rem", maxHeight: 190, overflow: "auto" }}>
            {status.changelog.map((c) => (
              <div key={c.sha} style={{ fontSize: "0.8rem", marginBottom: "0.35rem", display: "flex", gap: "0.5rem" }}>
                <code style={{ color: "#34d399" }}>{c.sha}</code>
                <span>{c.message}</span>
              </div>
            ))}
          </div>
        )}
        {msg && <div className="callout callout-warn" style={{ marginBottom: "0.6rem" }}>{msg}</div>}
        {manualCmd && (
          <pre style={{ background: "#070b10", color: "#e6edf3", padding: "0.6rem", borderRadius: 6, fontSize: 12, marginBottom: "0.6rem" }}>
            {manualCmd}
          </pre>
        )}
        <div className="row">
          <button className="btn btn-sm btn-primary" disabled={applying} onClick={handleApply}>
            {applying ? "Updating..." : isWasmMode() ? "Reload Nightly" : status.canSelfUpdate ? "Update Now" : "Show Update Command"}
          </button>
          {!isWasmMode() && (
            <button className="btn btn-sm" onClick={() => api.updateReloadBanks().then(() => setMsg("Banks reloaded!")) }>
              Reload Banks
            </button>
          )}
          <div className="spacer" />
          <a className="btn btn-sm btn-ghost" href={status.releaseUrl} target="_blank" rel="noreferrer">View Commits ↗</a>
          <button className="btn btn-sm btn-ghost" onClick={handleDismiss}>Dismiss</button>
        </div>
      </div>
    </div>
  );
}
