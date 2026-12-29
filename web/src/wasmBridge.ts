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

export interface WasmHandle {
  version: string;
  commit: string;
  channel: string;
  freshSeed: (prev: string) => string;
  scoreMCQ: (selectedJSON: string, correctJSON: string) => boolean;
  initHistory: () => string;
}

interface TrackQuestion {
  id: string;
  title: string;
  domain: string;
  difficulty?: string;
  weight: number;
  targetSeconds?: number;
  markdown: string;
  docs?: { label: string; url: string }[];
  hints?: string[];
  solution?: string;
  options?: string[];
  correct?: number[];
  multi?: boolean;
  checks?: { id: string; desc: string; kind: string; points: number }[];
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
  const res = await fetch(`${baseUrl()}${rel}`);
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
  session: async () => readSession(),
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
    const durSec = mode === "exam" ? b.durationSec : mode === "mastery" ? b.masterySec : 0;
    const sess: StoredSession = {
      state: "running",
      bankId: b.id,
      bankTitle: b.title,
      examType: b.examType,
      mode: (mode as "training" | "mastery" | "exam") || "training",
      seed: finalSeed,
      retryOfSeed: extra?.retryOfSeed,
      startedAt: new Date().toISOString(),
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
    const td = await loadTrack(sess.bankId || "");
    const q = td.questions.find((x) => x.id === id);
    if (!q) throw new Error("question not found");
    return {
      id: q.id,
      title: q.title,
      domain: q.domain,
      weight: q.weight,
      targetSeconds: q.targetSeconds,
      markdown: q.markdown,
      docs: q.docs,
      options: q.options,
      multi: q.multi,
    };
  },
  hint: async (id: string) => {
    const sess = readSession();
    const td = await loadTrack(sess.bankId || "");
    const q = td.questions.find((x) => x.id === id);
    return { markdown: q?.hints?.[0] || "Review the task requirements and inspect the target configuration." };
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
  resetOne: async () => ({ ok: true }),
  reset: async () => {
    localStorage.removeItem(SESSION_KEY);
    return { ok: true };
  },
  checkOne: async (id: string): Promise<QuestionResult> => {
    const sess = readSession();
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
    return {
      id: q.id,
      title: q.title,
      domain: q.domain,
      earned: 0,
      total: (q.checks || []).reduce((a, c) => a + c.points, 0) || q.weight,
      verdict: "partial",
      checks: (q.checks || []).map((c) => ({
        id: c.id,
        desc: c.desc,
        kind: c.kind,
        points: c.points,
        earned: 0,
        passed: false,
        message: "Live hands-on grading requires local linux-forge server or container runtime.",
      })),
      solution: q.solution,
    };
  },
  runSolution: async (id: string) => {
    const qr = await wasmApi.checkOne(id);
    return {
      command: "(browser WASM preview)",
      stdout: "WASM Nightly runs MCQs & full lab reference in-browser. Install locally for live root terminal grading:\ncurl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up",
      stderr: "",
      exitCode: 0,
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
  systemOverview: async () => ({
    hostname: "browser-wasm-01",
    distro: "linux-forge WASM Nightly",
    kernel: "wasm32",
    uptime: "0m",
    users: [{ name: "root", uid: 0, gid: 0, shell: "/bin/bash", home: "/root", locked: false }],
    groups: [{ name: "root", gid: 0, members: ["root"] }],
    units: [],
    processes: [],
    ufwEnabled: false,
    ufwDefault: "deny",
    ufwRules: [],
    disks: [],
    vgs: [],
    lvs: [],
    mounts: [],
    containers: [],
    crontabs: {},
    journal: [{ time: new Date().toISOString().slice(11, 19), unit: "wasm", level: "info", message: "Browser WASM runtime ready. Install locally for live root sandbox & Docker." }],
  }),
  systemFiles: async () => ({ files: [] }),
  systemFile: async (path: string) => ({ path, lines: 0, content: "Install linux-forge locally for live container filesystem access." }),
  systemAudit: async () => ({ entries: [] }),
  clearAudit: async () => ({ ok: true }),
  systemReset: async () => ({ ok: true }),
};
