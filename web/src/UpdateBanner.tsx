import { useEffect, useRef, useState } from "react";
import { api, type UpdateStatus } from "./api";
import {
  checkLatestReleaseFallback,
  shouldAutoPopupForUser,
  skipUpdateForUser,
  snoozeUpdateForUser,
  updateKeyOf,
} from "./otaUser";
import { applyWasmUpdate, checkWasmUpdate, isWasmMode } from "./otaWasm";

export function UpdateBanner() {
  const [status, setStatus] = useState<UpdateStatus | null>(null);
  const [open, setOpen] = useState(false);
  const [applying, setApplying] = useState(false);
  const [msg, setMsg] = useState("");
  const [manualCmd, setManualCmd] = useState("");
  const seenKeyRef = useRef<string>("");

  const poll = async (forceOpen = false) => {
    try {
      let st: UpdateStatus | null = null;
      try {
        st = isWasmMode() ? await checkWasmUpdate() : await api.updateStatus();
      } catch {
        st = null;
      }
      // Fallback: check latest GitHub Release directly from the user's browser only when
      // running non-WASM and the server endpoint is unreachable (prevents redundant 403s).
      if (!isWasmMode() && !st) {
        const rel = await checkLatestReleaseFallback();
        if (rel) st = rel;
      }
      if (!st) return;
      setStatus(st);
      if (st.updateAvailable) {
        const key = updateKeyOf(st);
        if (forceOpen || (shouldAutoPopupForUser(st) && key !== seenKeyRef.current)) {
          seenKeyRef.current = key;
          setOpen(true);
        }
      }
    } catch {
      // Offline or restarting — ignore silently.
    }
  };

  useEffect(() => {
    poll();
    const t = setInterval(() => poll(), 60000);
    const onFocus = () => poll();
    const onVis = () => {
      if (document.visibilityState === "visible") poll();
    };
    const onManual = () => poll(true);
    window.addEventListener("focus", onFocus);
    document.addEventListener("visibilitychange", onVis);
    window.addEventListener("lf-check-updates", onManual);
    return () => {
      clearInterval(t);
      window.removeEventListener("focus", onFocus);
      document.removeEventListener("visibilitychange", onVis);
      window.removeEventListener("lf-check-updates", onManual);
    };
  }, []);

  const handleLater = () => {
    snoozeUpdateForUser();
    setOpen(false);
  };

  const handleSkip = () => {
    if (status) skipUpdateForUser(status);
    setOpen(false);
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
      }
      setApplying(false);
    } catch (e) {
      setMsg(status?.manualCommand ? "Run the command below to upgrade:" : `Update failed: ${(e as Error).message}`);
      if (status?.manualCommand) setManualCmd(status.manualCommand);
      setApplying(false);
    }
  };

  if (!status?.updateAvailable) return null;

  const badgeLabel = status.latestVersion && status.latestVersion !== status.version
    ? `↑ Update v${status.latestVersion}`
    : `↑ Update ${status.latestCommit}`;

  if (!open) {
    return (
      <button
        type="button"
        onClick={() => setOpen(true)}
        style={{
          position: "fixed",
          right: 16,
          bottom: 16,
          zIndex: 90,
          background: "#064e3b",
          color: "#6ee7b7",
          border: "1px solid #10b981",
          borderRadius: 999,
          padding: "7px 14px",
          fontSize: 12.5,
          fontWeight: 700,
          cursor: "pointer",
          boxShadow: "0 8px 24px rgba(0,0,0,0.35)",
        }}
      >
        {badgeLabel}
      </button>
    );
  }

  return (
    <div className="modal-bg" onClick={handleLater}>
      <div className="modal" style={{ maxWidth: 560 }} onClick={(e) => e.stopPropagation()}>
        <div className="row" style={{ marginBottom: "0.6rem" }}>
          <span className="pill pill-green">{isWasmMode() ? "WASM NIGHTLY" : "NEW UPDATE"}</span>
          <strong>New Version Available</strong>
          <div className="spacer" />
          <button className="btn btn-sm btn-ghost" onClick={handleLater}>Remind Later</button>
        </div>
        <p style={{ fontSize: "0.86rem", color: "var(--text-2)", margin: "0 0 0.6rem" }}>
          {status.latestVersion && status.latestVersion !== status.version ? (
            <>You are on <code>v{status.version}</code> → latest release is <strong><code>v{status.latestVersion}</code></strong></>
          ) : (
            <>Channel <code>{status.channel}</code>: <code>{status.currentCommit}</code> → <code>{status.latestCommit}</code> (v{status.version})</>
          )}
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
          <pre style={{ background: "#070b10", color: "#e6edf3", padding: "0.6rem", borderRadius: 6, fontSize: 12, marginBottom: "0.6rem", overflowX: "auto" }}>
            {manualCmd}
          </pre>
        )}
        <div className="row" style={{ flexWrap: "wrap", gap: "0.4rem" }}>
          <button className="btn btn-sm btn-primary" disabled={applying} onClick={handleApply}>
            {applying ? "Updating..." : isWasmMode() ? "Reload Nightly" : status.canSelfUpdate ? "Update Now" : "Show Update Command"}
          </button>
          <button className="btn btn-sm" onClick={handleLater}>Remind Me Later (30m)</button>
          <div className="spacer" />
          {status.releaseUrl && (
            <a className="btn btn-sm btn-ghost" href={status.releaseUrl} target="_blank" rel="noreferrer">View Release ↗</a>
          )}
          <button className="btn btn-sm btn-ghost" onClick={handleSkip}>Skip This Version</button>
        </div>
        <div style={{ marginTop: "0.55rem", fontSize: 11.5, color: "var(--muted)" }}>
          Update reminders &amp; skip state are saved per user in your browser (<code>localStorage</code>).
        </div>
      </div>
    </div>
  );
}
