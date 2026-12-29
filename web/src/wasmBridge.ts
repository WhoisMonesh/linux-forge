// Pure-browser WASM bridge & local static-data API implementation for linux-forge Nightly.
import type {
  Analytics,
  Attempt,
  BankSummary,
  QuestionDetail,
  QuestionResult,
  Results,
  SessionSnapshot,
  StudyGuide,
} from "./api";
import {
  applySetupScript,
  changedWasmFiles,
  clearWasmAudit,
  diffWasmFile,
  execWasmScript,
  getVState,
  getWasmOverview,
  getWasmTopology,
  gradeWasmCheck,
  healWasmChaos,
  injectWasmChaos,
  listWasmLabFiles,
  markVStateStaged,
  readWasmFile,
  resetVState,
  snapshotWasmBaseline,
  writeWasmFile,
  type WasmCheckSpec,
} from "./wasmRuntime";

export interface WasmHandle {
  version: string;
  commit: string;
  channel: string;
  freshSeed: (prev: string) => string;
  scoreMCQ: (selectedJSON: string, correctJSON: string) => boolean;
  initHistory: () => string;
}

interface ParamSpec {
  type: string;
  choices?: string[];
  min?: number;
  max?: number;
  prefix?: string;
}

interface TrackQuestion {
  id: string;
  title: string;
  domain: string;
  difficulty?: string;
  weight: number;
  targetSeconds?: number;
  params?: Record<string, ParamSpec>;
  markdown: string;
  setup?: string;
  docs?: { label: string; url: string }[];
  hints?: string[];
  solution?: string;
  options?: string[];
  correct?: number[];
  multi?: boolean;
  checks?: WasmCheckSpec[];
}

interface TrackData {
  id: string;
  tips: string;
  questions: TrackQuestion[];
}

interface StoredSession extends SessionSnapshot {
  questionIds?: string[];
  retryOfSeed?: string;
}

const SESSION_KEY = "lf.wasm.session";
const HISTORY_KEY = "lf.wasm.history";
const RESULTS_KEY = "lf.wasm.results";

let banksCache: { banks: BankSummary[]; totalTasks: number } | null = null;
let searchCache: [string, string, string, string, string][] | null = null;
const trackCache = new Map<string, TrackData>();
let wasmBootStarted = false;

declare const __LF_VERSION__: string;
declare const __LF_COMMIT__: string;

export function getWasm(): WasmHandle | null {
  if (typeof window === "undefined") return null;
  return (window as unknown as { linuxForgeWasm?: WasmHandle }).linuxForgeWasm || null;
}

export async function bootWasm(): Promise<void> {
  if (wasmBootStarted || typeof window === "undefined") return;
  wasmBootStarted = true;
  const base = import.meta.env.BASE_URL || "/";
  try {
    if ("serviceWorker" in navigator) {
      navigator.serviceWorker.register(`${base}sw.js`).catch(() => {});
    }
    // Load Go's wasm_exec.js then instantiate lf.wasm
    await new Promise<void>((resolve, reject) => {
      const s = document.createElement("script");
      s.src = `${base}wasm_exec.js`;
      s.onload = () => resolve();
      s.onerror = () => reject(new Error("failed to load wasm_exec.js"));
      document.head.appendChild(s);
    });
    const GoCtor = (window as unknown as { Go?: new () => { importObject: WebAssembly.Imports; run: (inst: WebAssembly.Instance) => void } }).Go;
    if (!GoCtor) return;
    const go = new GoCtor();
    const res = await fetch(`${base}lf.wasm`);
    const bytes = await res.arrayBuffer();
    const { instance } = await WebAssembly.instantiate(bytes, go.importObject);
    go.run(instance);
  } catch {
    // Graceful fallback: static JSON + JS helpers still work even if WASM fails to boot.
  }
}

function baseUrl(): string {
  return import.meta.env.BASE_URL || "/";
}

async function fetchJSON<T>(rel: string): Promise<T> {
  const v = typeof __LF_COMMIT__ !== "undefined" ? __LF_COMMIT__ : "dev";
  const sep = rel.includes("?") ? "&" : "?";
  const res = await fetch(`${baseUrl()}${rel}${sep}v=${encodeURIComponent(v)}`, { cache: "no-store" });
  if (!res.ok) throw new Error(`HTTP ${res.status} loading ${rel}`);
  return (await res.json()) as T;
}

async function loadBanks(): Promise<{ banks: BankSummary[]; totalTasks: number }> {
  if (!banksCache) banksCache = await fetchJSON<{ banks: BankSummary[]; totalTasks: number }>("data/banks.json");
  return banksCache!;
}

async function loadTrack(bankId: string): Promise<TrackData> {
  let td = trackCache.get(bankId);
  if (!td) {
    td = await fetchJSON<TrackData>(`data/tracks/${bankId}.json`);
    trackCache.set(bankId, td);
  }
  return td;
}

function readHistory(): Attempt[] {
  try {
    const parsed = JSON.parse(localStorage.getItem(HISTORY_KEY) || "[]");
    return Array.isArray(parsed) ? parsed : [];
  } catch {
    return [];
  }
}

function writeHistory(items: Attempt[]): void {
  localStorage.setItem(HISTORY_KEY, JSON.stringify(items));
}

function readSession(): StoredSession {
  try {
    return JSON.parse(localStorage.getItem(SESSION_KEY) || '{"state":"idle","durationSeconds":0}');
  } catch {
    return { state: "idle", durationSeconds: 0 };
  }
}

function writeSession(s: StoredSession): void {
  localStorage.setItem(SESSION_KEY, JSON.stringify(s));
}

export function freshRetrySeed(prevSeed: string): string {
  const w = getWasm();
  if (w) return w.freshSeed(prevSeed);
  for (let i = 0; i < 8; i++) {
    const s = Math.floor(Math.random() * 0xffffff).toString(16).padStart(6, "0");
    if (s !== prevSeed) return s;
  }
  return "f0e1d2";
}

function buildAnalytics(attempts: Attempt[]): Analytics {
  const total = attempts.length;
  if (total === 0) {
    return { totalAttempts: 0, passCount: 0, passRate: 0, currentStreak: 0, bestScore: 0, avgScore: 0, recentTrend: [] };
  }
  let passCount = 0;
  let best = 0;
  let sum = 0;
  let streak = 0;
  attempts.forEach((a, i) => {
    sum += a.percent;
    if (a.percent > best) best = a.percent;
    if (a.passed) passCount++;
    if (i === streak && a.passed) streak++;
  });
  return {
    totalAttempts: total,
    passCount,
    passRate: Math.round((passCount * 100) / total),
    currentStreak: streak,
    bestScore: best,
    avgScore: Math.round(sum / total),
    recentTrend: attempts.slice(0, 12).reverse().map((a) => a.percent),
  };
}

let stagingPromise: Promise<void> | null = null;

function sessionKeyOf(s: StoredSession): string {
  return `${s.bankId || ""}:${s.seed || ""}:${s.startedAt || ""}`;
}

function hashStr(s: string): number {
  let h = 2166136261 >>> 0;
  for (let i = 0; i < s.length; i++) {
    h ^= s.charCodeAt(i);
    h = Math.imul(h, 16777619) >>> 0;
  }
  return h >>> 0;
}

function resolveParams(seed: string, qid: string, specs?: Record<string, ParamSpec>): Record<string, string> {
  const out: Record<string, string> = {};
  if (!specs) return out;
  for (const k of Object.keys(specs).sort()) {
    const sp = specs[k];
    const n = hashStr(`${seed}\x00${qid}\x00${k}`);
    if (sp.type === "choice" && sp.choices?.length) out[k] = sp.choices[n % sp.choices.length];
    else if (sp.type === "int" || sp.type === "port") {
      const span = (sp.max ?? 0) - (sp.min ?? 0) + 1;
      out[k] = String((sp.min ?? 0) + (span > 0 ? n % span : 0));
    } else if (sp.type === "slug") out[k] = `${sp.prefix || "srv"}-${n.toString(16).slice(0, 4)}`;
  }
  return out;
}

function renderTpl(src: string, params: Record<string, string>): string {
  if (!src || !src.includes("{{")) return src;
  return src.replace(/\{\{\.([A-Za-z0-9_]+)\}\}/g, (_, k) => params[k] ?? "");
}

async function ensureSessionStaged(sess: StoredSession): Promise<void> {
  if (sess.state !== "running" || sess.examType !== "hands-on" || !sess.bankId) return;
  const key = sessionKeyOf(sess);
  const st = getVState();
  if (st.hostname === "browser-wasm-01" && st.stagedFor === key) return;
  if (st.hostname === "browser-wasm-01" && !st.stagedFor && listWasmLabFiles().length > 1) {
    markVStateStaged(key);
    return;
  }
  if (stagingPromise) {
    await stagingPromise;
    return;
  }
  stagingPromise = (async () => {
    try {
      const td = await loadTrack(sess.bankId!);
      const wantedIds = new Set(sess.questionIds || sess.questions?.map((q) => q.id) || []);
      resetVState("browser-wasm-01");
      for (const q of td.questions) {
        if ((wantedIds.size === 0 || wantedIds.has(q.id)) && q.setup) {
          applySetupScript(renderTpl(q.setup, resolveParams(sess.seed || "", q.id, q.params)));
        }
      }
      snapshotWasmBaseline();
      markVStateStaged(key);
    } finally {
      stagingPromise = null;
    }
  })();
  await stagingPromise;
}

export const wasmApi = {
  info: async () => {
    const b = await loadBanks();
    return {
      name: "linux-forge",
      version: typeof __LF_VERSION__ !== "undefined" ? __LF_VERSION__ : "0.5.0",
      commit: typeof __LF_COMMIT__ !== "undefined" ? __LF_COMMIT__ : "dev",
      profile: "wasm",
      runtimes: ["browser-wasm"],
      totalTracks: b.banks.length,
      totalTasks: b.totalTasks,
      uptimeSec: 0,
    };
  },
  banks: async () => ({ banks: (await loadBanks()).banks }),
  bankDetail: async (id: string) => ({ tips: (await loadTrack(id)).tips || "" }),
  session: async () => {
    const s = readSession();
    await ensureSessionStaged(s);
    return s;
  },
  start: async (
    bankId: string,
    mode: string,
    seed: string,
    domains: string[],
    _adaptive: boolean,
    extra?: { questionIds?: string[]; retryOfSeed?: string }
  ) => {
    const { banks } = await loadBanks();
    const b = banks.find((x) => x.id === bankId);
    if (!b) throw new Error("track not found");
    const td = await loadTrack(bankId);
    let pool = td.questions;
    if (extra?.questionIds?.length) {
      const wanted = new Set(extra.questionIds);
      pool = td.questions.filter((q) => wanted.has(q.id));
    } else if (domains.length > 0) {
      const dset = new Set(domains);
      pool = td.questions.filter((q) => dset.has(q.domain));
    }
    const maxLen = extra?.questionIds?.length ? pool.length : Math.min(pool.length, b.examLength || 16);
    const chosen = pool.slice(0, maxLen);
    const finalSeed =
      extra?.retryOfSeed && (!seed || seed === extra.retryOfSeed)
        ? freshRetrySeed(extra.retryOfSeed)
        : seed || freshRetrySeed("");
    if (b.examType === "hands-on") {
      resetVState("browser-wasm-01");
      for (const q of chosen) {
        if (q.setup) applySetupScript(renderTpl(q.setup, resolveParams(finalSeed, q.id, q.params)));
      }
      snapshotWasmBaseline();
    }
    const durSec = mode === "exam" ? b.durationSec : mode === "mastery" ? b.masterySec : 0;
    const startedAt = new Date().toISOString();
    if (b.examType === "hands-on") {
      markVStateStaged(`${b.id}:${finalSeed}:${startedAt}`);
    }
    const sess: StoredSession = {
      state: "running",
      bankId: b.id,
      bankTitle: b.title,
      examType: b.examType,
      mode: (mode as "training" | "mastery" | "exam") || "training",
      seed: finalSeed,
      retryOfSeed: extra?.retryOfSeed,
      startedAt,
      durationSeconds: durSec,
      helpAllowed: mode === "training" || !mode,
      answers: {},
      questionIds: chosen.map((q) => q.id),
      questions: chosen.map((q) => ({
        id: q.id,
        title: q.title,
        domain: q.domain,
        difficulty: q.difficulty,
        weight: q.weight,
        targetSeconds: q.targetSeconds,
        hintCount: q.hints?.length || 0,
      })),
    };
    writeSession(sess);
    return { seed: finalSeed, questionCount: chosen.length };
  },
  question: async (id: string): Promise<QuestionDetail> => {
    const sess = readSession();
    await ensureSessionStaged(sess);
    const td = await loadTrack(sess.bankId || "");
    const q = td.questions.find((x) => x.id === id);
    if (!q) throw new Error("question not found");
    const params = resolveParams(sess.seed || "", q.id, q.params);
    return {
      id: q.id,
      title: q.title,
      domain: q.domain,
      weight: q.weight,
      targetSeconds: q.targetSeconds,
      params,
      markdown: renderTpl(q.markdown, params),
      docs: q.docs,
      options: q.options,
      multi: q.multi,
    };
  },
  hint: async (id: string, level = 1) => {
    const sess = readSession();
    const td = await loadTrack(sess.bankId || "");
    const q = td.questions.find((x) => x.id === id);
    const params = q ? resolveParams(sess.seed || "", q.id, q.params) : {};
    const hints = q?.hints || [];
    const idx = Math.min(Math.max(level - 1, 0), Math.max(hints.length - 1, 0));
    return { markdown: renderTpl(hints[idx] || "Review the task requirements and inspect the target configuration.", params) };
  },
  solution: async (id: string) => {
    const sess = readSession();
    const td = await loadTrack(sess.bankId || "");
    const q = td.questions.find((x) => x.id === id);
    return { markdown: q?.solution || "" };
  },
  answer: async (id: string, selected: number[]) => {
    const sess = readSession();
    sess.answers = { ...(sess.answers || {}), [id]: selected };
    writeSession(sess);
    return { ok: true };
  },
  focus: async () => ({ ok: true }),
  resetOne: async (id: string) => {
    const sess = readSession();
    if (sess.bankId) {
      const td = await loadTrack(sess.bankId);
      const q = td.questions.find((x) => x.id === id);
      if (q?.setup) applySetupScript(q.setup);
    }
    return { ok: true };
  },
  reset: async () => {
    localStorage.removeItem(SESSION_KEY);
    return { ok: true };
  },
  checkOne: async (id: string): Promise<QuestionResult> => {
    const sess = readSession();
    await ensureSessionStaged(sess);
    const td = await loadTrack(sess.bankId || "");
    const q = td.questions.find((x) => x.id === id);
    if (!q) throw new Error("question not found");
    if (sess.examType === "mcq") {
      const sel = [...(sess.answers?.[id] || [])].sort((a, b) => a - b);
      const cor = [...(q.correct || [])].sort((a, b) => a - b);
      const w = getWasm();
      const ok = w ? w.scoreMCQ(JSON.stringify(sel), JSON.stringify(cor)) : JSON.stringify(sel) === JSON.stringify(cor);
      return {
        id: q.id,
        title: q.title,
        domain: q.domain,
        earned: ok ? q.weight : 0,
        total: q.weight,
        verdict: ok ? "correct" : "failed",
        selected: sel,
        correct: cor,
        options: q.options,
        solution: q.solution,
      };
    }
    const results = (q.checks || []).map((c) => gradeWasmCheck(c));
    const earned = results.reduce((s, r) => s + r.earned, 0);
    const total = results.reduce((s, r) => s + r.points, 0);
    return {
      id: q.id,
      title: q.title,
      domain: q.domain,
      earned,
      total,
      verdict: total > 0 && earned >= total ? "correct" : earned > 0 ? "partial" : "failed",
      checks: results,
      solution: q.solution,
    };
  },
  runSolution: async (id: string) => {
    const sess = readSession();
    await ensureSessionStaged(sess);
    const td = await loadTrack(sess.bankId || "");
    const q = td.questions.find((x) => x.id === id);
    const m = (q?.solution || "").match(/```bash\s*\n([\s\S]*?)```/);
    const cmd = m ? m[1].trim() : "";
    const execRes = cmd ? execWasmScript(cmd, true) : { stdout: "", stderr: "No bash block found", exitCode: 1 };
    const qr = await wasmApi.checkOne(id);
    return {
      command: cmd,
      stdout: execRes.stdout,
      stderr: execRes.stderr,
      exitCode: execRes.exitCode,
      result: qr,
    };
  },
  checkAll: async (): Promise<Results> => {
    const sess = readSession();
    const qids = sess.questionIds || sess.questions?.map((q) => q.id) || [];
    const qs: QuestionResult[] = [];
    for (const qid of qids) qs.push(await wasmApi.checkOne(qid));
    const earned = qs.reduce((s, q) => s + q.earned, 0);
    const total = qs.reduce((s, q) => s + q.total, 0);
    const pct = total > 0 ? Math.round((earned * 100) / total) : 0;
    return {
      bankId: sess.bankId || "",
      certification: (sess.bankId || "").toUpperCase(),
      mode: sess.mode || "training",
      seed: sess.seed || "",
      elapsedSeconds: 0,
      earned,
      total,
      percent: pct,
      passingScore: 70,
      passed: pct >= 70,
      durationMs: 1,
      questions: qs,
      domains: [],
    };
  },
  end: async (): Promise<Results> => {
    const res = await wasmApi.checkAll();
    const sess = readSession();
    sess.state = "ended";
    writeSession(sess);
    localStorage.setItem(RESULTS_KEY, JSON.stringify(res));
    const failedIds = res.questions.filter((q) => q.verdict !== "correct").map((q) => q.id);
    const hist = readHistory();
    hist.unshift({
      id: `${res.bankId}-${res.seed}-${Date.now()}`,
      bankId: res.bankId,
      certification: res.certification,
      mode: res.mode,
      seed: res.seed,
      at: new Date().toISOString(),
      percent: res.percent,
      passed: res.passed,
      elapsedSeconds: res.elapsedSeconds,
      failedIds,
    });
    writeHistory(hist);
    return res;
  },
  results: async (): Promise<Results> => {
    const raw = localStorage.getItem(RESULTS_KEY);
    if (!raw) throw new Error("no results available");
    return JSON.parse(raw) as Results;
  },
  history: async () => ({ attempts: readHistory() }),
  analytics: async () => buildAnalytics(readHistory()),
  importHistory: async (items: Attempt[]) => {
    const cur = readHistory();
    const seen = new Set(cur.map((a) => a.id));
    let added = 0;
    for (const it of items) {
      if (it.id && !seen.has(it.id)) {
        cur.push(it);
        seen.add(it.id);
        added++;
      }
    }
    writeHistory(cur);
    return { added };
  },
  clearHistory: async () => {
    writeHistory([]);
    return { ok: true };
  },
  reference: async () => fetchJSON<{ items: { category: string; cmd: string; desc: string }[] }>("data/reference.json"),
  guides: async () => fetchJSON<{ guides: StudyGuide[] }>("data/guides.json"),
  recommendations: async () => {
    const { banks } = await loadBanks();
    const core = ["linux-cert-mcq", "foundations-root", "kubernetes-troubleshooting", "apache-httpd", "ansible-automation"];
    return {
      recommendations: core
        .map((id) => banks.find((b) => b.id === id))
        .filter((b): b is BankSummary => Boolean(b))
        .map((b) => ({
          bankId: b.id,
          title: b.title,
          avgPct: 0,
          reason: b.examType === "mcq" ? "Fully interactive & graded in browser WASM" : "Full scenario lab preview in browser",
        })),
    };
  },
  searchLabs: async (q: string, limit = 20) => {
    if (!searchCache) searchCache = await fetchJSON<[string, string, string, string, string][]>("data/search.json");
    const ql = q.toLowerCase();
    const hits = [];
    for (const [bankId, id, title, domain, examType] of searchCache!) {
      if (title.toLowerCase().includes(ql) || id.toLowerCase().includes(ql) || bankId.toLowerCase().includes(ql) || domain.toLowerCase().includes(ql)) {
        hits.push({ bankId, bankTitle: bankId, examType, id, title, domain });
        if (hits.length >= limit) break;
      }
    }
    return { query: q, count: hits.length, hits };
  },
  systemOverview: async () => {
    await ensureSessionStaged(readSession());
    return getWasmOverview();
  },
  systemFiles: async () => {
    await ensureSessionStaged(readSession());
    return { files: listWasmLabFiles() };
  },
  systemFile: async (path: string) => {
    await ensureSessionStaged(readSession());
    const f = readWasmFile(path);
    if (!f) throw new Error(`${path}: No such file`);
    return f;
  },
  systemFileDiff: async (path: string) => {
    await ensureSessionStaged(readSession());
    return diffWasmFile(path);
  },
  systemDiffSummary: async () => {
    await ensureSessionStaged(readSession());
    const files = changedWasmFiles();
    return { count: files.length, files };
  },
  systemFileSave: async (path: string, content: string) => {
    await ensureSessionStaged(readSession());
    const r = writeWasmFile(path, content);
    return { ok: true, ...r };
  },
  srsDue: async () => {
    const hist = readHistory();
    const intervals = [1, 3, 7, 14, 30];
    const now = Date.now();
    const map = new Map<string, { bankId: string; qid: string; lastSeen: string; streak: number; failed: boolean }>();
    for (let i = hist.length - 1; i >= 0; i--) {
      const a = hist[i];
      for (const qid of a.failedIds || []) {
        const k = `${a.bankId}/${qid}`;
        map.set(k, { bankId: a.bankId, qid, lastSeen: a.at, streak: 0, failed: true });
      }
      if (a.passed && (!a.failedIds || a.failedIds.length === 0)) {
        for (const [k, st] of map.entries()) {
          if (st.bankId === a.bankId) map.set(k, { ...st, lastSeen: a.at, streak: st.streak + 1, failed: false });
        }
      }
    }
    const items = Array.from(map.values()).map((st) => {
      const intervalDays = intervals[Math.min(st.streak, intervals.length - 1)];
      const nextMs = new Date(st.lastSeen).getTime() + intervalDays * 86400 * 1000;
      const due = st.failed || now >= nextMs;
      return {
        bankId: st.bankId,
        bankTitle: st.bankId,
        questionId: st.qid,
        title: st.qid,
        lastSeen: st.lastSeen,
        nextDue: new Date(st.failed ? st.lastSeen : nextMs).toISOString(),
        intervalDays,
        streak: st.streak,
        due,
        reason: st.failed ? "Missed in last attempt — retry with fresh seed" : "Scheduled review interval reached",
      };
    });
    items.sort((a, b) => Number(b.due) - Number(a.due) || a.nextDue.localeCompare(b.nextDue));
    return { items };
  },
  roadmaps: async () => {
    const { banks } = await loadBanks();
    const bmap = new Map(banks.map((b) => [b.id, b]));
    const passed = new Set(readHistory().filter((a) => a.passed).map((a) => a.bankId));
    const best = new Map<string, number>();
    for (const a of readHistory()) best.set(a.bankId, Math.max(best.get(a.bankId) || 0, a.percent));
    const defs = [
      { id: "core-linux", title: "Linux Administrator Foundations", level: "Beginner", hours: 24, banks: ["foundations-root", "infra-sysadmin", "linux-troubleshooting"] },
      { id: "web-mw", title: "Apache, Tomcat & Middleware Ops", level: "Intermediate", hours: 28, banks: ["apache-httpd", "tomcat-java-apps", "app-servers-middleware", "web-troubleshooting", "middleware-ops"] },
      { id: "iac-auto", title: "Ansible, Terraform & Automation", level: "Intermediate", hours: 22, banks: ["ansible-automation", "terraform-iac", "scripting-automation"] },
      { id: "cloud-k8s", title: "Containers, Kubernetes & Cloud", level: "Intermediate–Adv", hours: 32, banks: ["containers-k8s-ops", "kubernetes-troubleshooting", "cloud-aws-gcp-azure", "service-mesh-api-gw"] },
      { id: "sec-iam", title: "Security Hardening, IAM & DevSecOps", level: "Advanced", hours: 26, banks: ["security-hardening", "security-compliance-devsecops", "iam-ldap-sso"] },
      { id: "net-storage", title: "Networking, VPN/DNS, DB & Storage DR", level: "Advanced", hours: 28, banks: ["networking-vpn-dns", "databases-messaging", "storage-backup-dr", "edge-cdn-mail-voip"] },
      { id: "sre-platform", title: "SRE, CI/CD, Data & Platform Eng", level: "Senior / Staff", hours: 34, banks: ["capstone-incidents", "devops-sre", "observability-cicd", "cicd-gitops-advanced", "sre-chaos-reliability", "data-engineering-streaming", "finops-platform-idp", "rhel-systemd-advanced"] },
    ];
    return {
      roadmaps: defs.map((rm) => {
        const tracks = rm.banks.filter((id) => bmap.has(id)).map((id) => ({
          id, title: bmap.get(id)!.title, labs: bmap.get(id)!.questionCount, bestPct: best.get(id) || 0, passed: passed.has(id),
        }));
        const done = tracks.filter((t) => t.passed).length;
        return { ...rm, total: tracks.length, done, pct: tracks.length ? Math.round((done * 100) / tracks.length) : 0, labs: tracks.reduce((s, t) => s + t.labs, 0), tracks };
      }),
    };
  },
  topology: async () => getWasmTopology(),
  chaosInject: async (scenario: string) => injectWasmChaos(scenario),
  chaosHeal: async () => healWasmChaos(),
  systemAudit: async () => ({ entries: getVState().audit }),
  clearAudit: async () => {
    clearWasmAudit();
    return { ok: true };
  },
  systemReset: async () => {
    const sess = readSession();
    resetVState("browser-wasm-01");
    if (sess.bankId && sess.examType === "hands-on") {
      const td = await loadTrack(sess.bankId);
      const qids = new Set(sess.questionIds || []);
      for (const q of td.questions) {
        if (qids.has(q.id) && q.setup) applySetupScript(renderTpl(q.setup, resolveParams(sess.seed || "", q.id, q.params)));
      }
      snapshotWasmBaseline();
      markVStateStaged(sessionKeyOf(sess));
    }
    return { ok: true };
  },
};
