import { useEffect, useMemo, useState } from "react";
import type { QuestionDetail, QuestionResult, SessionSnapshot } from "../api";
import { isWasmMode } from "../otaWasm";

const REPO = "WhoisMonesh/linux-forge";
const MAX_URL_BODY = 6200;

export interface ReportIssueContext {
  session?: SessionSnapshot;
  question?: QuestionDetail | null;
  liveCheck?: QuestionResult | null;
  profile?: string;
}

type Category = {
  id: string;
  label: string;
  labels: string[];
  prefix: string;
};

const CATEGORIES: Category[] = [
  { id: "lab", label: "Lab bug / broken check", labels: ["bug", "lab"], prefix: "[Lab Bug]" },
  { id: "content", label: "Solution / hint error", labels: ["bug", "content"], prefix: "[Solution/Hint]" },
  { id: "terminal", label: "Terminal / Sandbox", labels: ["bug", "terminal"], prefix: "[Terminal/Sandbox]" },
  { id: "ui", label: "UI / UX issue", labels: ["bug", "ui"], prefix: "[UI]" },
  { id: "enhancement", label: "Feature request", labels: ["enhancement"], prefix: "[Feature]" },
];

const recentErrors: string[] = [];
let captureInstalled = false;

export function installIssueErrorCapture(): void {
  if (captureInstalled || typeof window === "undefined") return;
  captureInstalled = true;
  const push = (msg: string) => {
    const clean = msg.replace(/\s+/g, " ").trim().slice(0, 300);
    if (!clean) return;
    recentErrors.push(`[${new Date().toISOString().slice(11, 19)}] ${clean}`);
    if (recentErrors.length > 12) recentErrors.shift();
  };
  window.addEventListener("error", (ev) => push(`error: ${ev.message || ev.error || "unknown"}`));
  window.addEventListener("unhandledrejection", (ev) => push(`rejection: ${String(ev.reason || "unknown")}`));
  const origError = console.error.bind(console);
  console.error = (...args: unknown[]) => {
    push(args.map((a) => (typeof a === "string" ? a : a instanceof Error ? a.message : "")).filter(Boolean).join(" "));
    origError(...args);
  };
}

function buildDiagnostics(ctx: ReportIssueContext, includeChecks: boolean, includeEnv: boolean, includeErrors: boolean): string {
  const parts: string[] = [];
  const q = ctx.question;
  const s = ctx.session;
  if (includeEnv) {
    parts.push("### Lab & Environment");
    parts.push(`- **Profile:** \`${ctx.profile || "sandbox"}\``);
    if (s?.bankId) parts.push(`- **Track:** \`${s.bankId}\` (${s.mode || "session"}, seed \`${s.seed || "-"}\`)`);
    if (q) {
      parts.push(`- **Lab:** \`${q.id}\` — ${q.title} (${q.domain})`);
      if (q.params && Object.keys(q.params).length > 0) {
        parts.push(`- **Seeded Params:** ${Object.entries(q.params).map(([k, v]) => `\`${k}=${v}\``).join(", ")}`);
      }
    }
    parts.push(`- **URL:** ${typeof window !== "undefined" ? window.location.href : ""}`);
    parts.push(`- **Browser:** ${typeof navigator !== "undefined" ? navigator.userAgent : ""}`);
    if (typeof window !== "undefined") parts.push(`- **Viewport:** ${window.innerWidth}×${window.innerHeight}`);
  }
  if (includeChecks && ctx.liveCheck) {
    const lc = ctx.liveCheck;
    parts.push("");
    parts.push(`### Last Check Result (\`${lc.id}\`: ${lc.verdict.toUpperCase()} — ${lc.earned}/${lc.total} pts)`);
    for (const c of lc.checks || []) {
      const mark = c.passed ? "PASS" : "FAIL";
      parts.push(`- [${mark}] \`${c.id}\`: ${c.desc}${c.message ? ` — ${c.message}` : ""}`);
    }
  }
  if (includeErrors && recentErrors.length > 0) {
    parts.push("");
    parts.push("### Recent Console / Runtime Errors");
    parts.push("```text");
    parts.push(recentErrors.join("\n"));
    parts.push("```");
  }
  return parts.join("\n");
}

interface Props {
  open: boolean;
  onClose: () => void;
  context: ReportIssueContext;
}

export function ReportIssueModal({ open, onClose, context }: Props) {
  const [catId, setCatId] = useState("lab");
  const [title, setTitle] = useState("");
  const [description, setDescription] = useState("");
  const [steps, setSteps] = useState("");
  const [expected, setExpected] = useState("");
  const [includeChecks, setIncludeChecks] = useState(true);
  const [includeEnv, setIncludeEnv] = useState(true);
  const [includeErrors, setIncludeErrors] = useState(true);
  const [ghAvailable, setGhAvailable] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [statusMsg, setStatusMsg] = useState<{ kind: "ok" | "warn" | "err"; text: string; url?: string } | null>(null);

  useEffect(() => {
    installIssueErrorCapture();
  }, []);

  useEffect(() => {
    if (!open) return;
    setStatusMsg(null);
    const nextCat = context.question ? "lab" : "ui";
    setCatId(nextCat);
    const prefix = CATEGORIES.find((c) => c.id === nextCat)?.prefix || "[Bug]";
    if (context.question && context.session?.bankId) {
      setTitle(`${prefix} ${context.session.bankId}/${context.question.id} — ${context.question.title}`);
    } else if (context.question) {
      setTitle(`${prefix} ${context.question.id} — ${context.question.title}`);
    } else {
      setTitle(`${prefix} `);
    }
    setDescription("");
    setSteps("");
    setExpected("");
    if (!isWasmMode()) {
      fetch("/api/issues/status")
        .then((r) => (r.ok ? r.json() : null))
        .then((d: { ghAvailable?: boolean } | null) => setGhAvailable(Boolean(d?.ghAvailable)))
        .catch(() => setGhAvailable(false));
    } else {
      setGhAvailable(false);
    }
  }, [open, context.question?.id, context.session?.bankId]);

  const cat = useMemo(() => CATEGORIES.find((c) => c.id === catId) || CATEGORIES[0], [catId]);

  const handleCategoryChange = (id: string) => {
    const oldPrefix = cat.prefix;
    const next = CATEGORIES.find((c) => c.id === id) || CATEGORIES[0];
    setCatId(id);
    setTitle((prev) => (prev.startsWith(oldPrefix) ? next.prefix + prev.slice(oldPrefix.length) : prev));
  };

  const fullBody = useMemo(() => {
    const sections: string[] = [];
    sections.push("### What happened?");
    sections.push(description.trim() || "_Describe the bug or issue here._");
    if (steps.trim()) sections.push("", "### Steps to reproduce", steps.trim());
    if (expected.trim()) sections.push("", "### Expected behavior", expected.trim());
    const diag = buildDiagnostics(context, includeChecks, includeEnv, includeErrors);
    if (diag) sections.push("", diag);
    return sections.join("\n");
  }, [description, steps, expected, context, includeChecks, includeEnv, includeErrors]);

  const openOnGitHub = async () => {
    const cleanTitle = title.trim() || `${cat.prefix} Issue report`;
    let body = fullBody;
    let truncated = false;
    if (body.length > MAX_URL_BODY) {
      truncated = true;
      body = body.slice(0, MAX_URL_BODY) + "\n\n_(Full diagnostics copied to clipboard — paste here if needed.)_";
      await navigator.clipboard?.writeText(fullBody).catch(() => {});
    }
    const params = new URLSearchParams({ title: cleanTitle, body, labels: cat.labels.join(",") });
    const url = `https://github.com/${REPO}/issues/new?${params.toString()}`;
    window.open(url, "_blank", "noopener,noreferrer");
    setStatusMsg({
      kind: truncated ? "warn" : "ok",
      text: truncated
        ? "Opened GitHub New Issue page (full diagnostics copied to clipboard)."
        : "Opened GitHub New Issue page with your report and diagnostics pre-filled.",
      url,
    });
  };

  const submitDirect = async () => {
    const cleanTitle = title.trim();
    if (!cleanTitle || cleanTitle === cat.prefix) {
      setStatusMsg({ kind: "err", text: "Please enter a short issue title before submitting." });
      return;
    }
    setSubmitting(true);
    setStatusMsg(null);
    try {
      const r = await fetch("/api/issues/report", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ title: cleanTitle, body: fullBody, labels: cat.labels }),
      });
      const d = (await r.json().catch(() => ({}))) as { url?: string; error?: string };
      if (!r.ok || !d.url) throw new Error(d.error || `HTTP ${r.status}`);
      setStatusMsg({ kind: "ok", text: "Issue created directly on GitHub!", url: d.url });
    } catch (e) {
      setStatusMsg({
        kind: "err",
        text: `Direct submission failed (${e instanceof Error ? e.message : String(e)}). Use "Create on GitHub ↗" instead.`,
      });
    } finally {
      setSubmitting(false);
    }
  };

  const copyMarkdown = async () => {
    await navigator.clipboard?.writeText(`# ${title.trim() || cat.prefix}\n\n${fullBody}`).catch(() => {});
    setStatusMsg({ kind: "ok", text: "Full issue markdown copied to clipboard." });
  };

  if (!open) return null;

  return (
    <div className="modal-bg" onClick={onClose}>
      <div className="modal" style={{ maxWidth: 680, maxHeight: "90vh", overflow: "auto", display: "flex", flexDirection: "column", gap: "0.7rem" }} onClick={(e) => e.stopPropagation()}>
        <div className="row" style={{ alignItems: "center", justifyContent: "space-between" }}>
          <div>
            <h3 style={{ margin: 0 }}>Report Issue on GitHub</h3>
            <div style={{ fontSize: "0.78rem", color: "var(--muted)", marginTop: 2 }}>
              Repo: <code>{REPO}</code>
              {context.question && context.session?.bankId && <> · Lab: <code>{context.session.bankId}/{context.question.id}</code></>}
            </div>
          </div>
          <button className="btn btn-sm btn-ghost" onClick={onClose} aria-label="Close">×</button>
        </div>

        <div className="row" style={{ flexWrap: "wrap", gap: "0.35rem" }}>
          {CATEGORIES.map((c) => (
            <button key={c.id} type="button" className={`btn btn-sm ${catId === c.id ? "btn-primary" : "btn-ghost"}`} onClick={() => handleCategoryChange(c.id)}>
              {c.label}
            </button>
          ))}
        </div>

        <input className="input" style={{ width: "100%" }} value={title} onChange={(e) => setTitle(e.target.value)} placeholder="[Lab Bug] Brief summary" />
        <textarea className="input" style={{ width: "100%", resize: "vertical" }} rows={3} value={description} onChange={(e) => setDescription(e.target.value)} placeholder="Describe the broken check, wrong command, or issue..." />

        <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: "0.6rem" }}>
          <textarea className="input" style={{ width: "100%", resize: "vertical" }} rows={2} value={steps} onChange={(e) => setSteps(e.target.value)} placeholder="Steps to reproduce (optional)" />
          <textarea className="input" style={{ width: "100%", resize: "vertical" }} rows={2} value={expected} onChange={(e) => setExpected(e.target.value)} placeholder="Expected behavior (optional)" />
        </div>

        <div className="callout" style={{ padding: "0.5rem 0.7rem", fontSize: "0.78rem" }}>
          <div className="row" style={{ flexWrap: "wrap", gap: "0.85rem", alignItems: "center" }}>
            <strong>Diagnostics:</strong>
            <label style={{ display: "inline-flex", gap: 4, alignItems: "center" }}>
              <input type="checkbox" checked={includeEnv} onChange={(e) => setIncludeEnv(e.target.checked)} /> Lab &amp; browser
            </label>
            <label style={{ display: "inline-flex", gap: 4, alignItems: "center" }}>
              <input type="checkbox" checked={includeChecks} onChange={(e) => setIncludeChecks(e.target.checked)} disabled={!context.liveCheck} /> Last check{context.liveCheck ? ` (${context.liveCheck.verdict})` : ""}
            </label>
            <label style={{ display: "inline-flex", gap: 4, alignItems: "center" }}>
              <input type="checkbox" checked={includeErrors} onChange={(e) => setIncludeErrors(e.target.checked)} /> Errors ({recentErrors.length})
            </label>
          </div>
        </div>

        {statusMsg && (
          <div className={`callout ${statusMsg.kind === "err" ? "callout-warn" : "callout-ok"}`} style={{ fontSize: "0.8rem" }}>
            {statusMsg.text}{" "}
            {statusMsg.url && <a href={statusMsg.url} target="_blank" rel="noreferrer" style={{ textDecoration: "underline", fontWeight: 600 }}>Open Issue ↗</a>}
          </div>
        )}

        <div className="row" style={{ justifyContent: "space-between", flexWrap: "wrap", gap: "0.5rem" }}>
          <button type="button" className="btn btn-sm btn-ghost" onClick={copyMarkdown}>Copy Markdown</button>
          <div className="row" style={{ gap: "0.5rem" }}>
            <button type="button" className="btn btn-sm" onClick={onClose}>Cancel</button>
            {ghAvailable && (
              <button type="button" className="btn btn-primary btn-sm" disabled={submitting} onClick={submitDirect}>
                {submitting ? "Creating..." : "Submit Directly to GitHub"}
              </button>
            )}
            <button type="button" className={`btn btn-sm ${ghAvailable ? "" : "btn-primary"}`} onClick={openOnGitHub}>
              Create on GitHub ↗
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
