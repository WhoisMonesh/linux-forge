import { isWasmMode } from "./otaWasm";
import { wasmApi } from "./wasmBridge";

export interface BankSummary {
  id: string;
  title: string;
  certification: string;
  track?: string;
  level?: string;
  description?: string;
  examType: "hands-on" | "mcq";
  duration: string;
  durationSec: number;
  masterySec: number;
  passingScore: number;
  examLength: number;
  questionCount: number;
  domainWeights: Record<string, number>;
  hasTips: boolean;
}

export interface SessionSnapshot {
  state: "idle" | "running" | "ended";
  bankId?: string;
  bankTitle?: string;
  examType?: "hands-on" | "mcq";
  mode?: "training" | "mastery" | "exam";
  seed?: string;
  retryOfSeed?: string;
  startedAt?: string;
  durationSeconds: number;
  remainingSec?: number;
  expired?: boolean;
  helpAllowed?: boolean;
  answers?: Record<string, number[]>;
  questions?: {
    id: string;
    title: string;
    domain: string;
    difficulty?: string;
    weight: number;
    targetSeconds?: number;
    hintCount: number;
  }[];
}

export interface QuestionDetail {
  id: string;
  title: string;
  domain: string;
  weight: number;
  targetSeconds?: number;
  params?: Record<string, string>;
  markdown: string;
  docs?: { label: string; url: string }[];
  options?: string[];
  multi?: boolean;
}

export interface CheckResult {
  id: string;
  desc: string;
  kind: string;
  points: number;
  earned: number;
  passed: boolean;
  message: string;
  actual?: string;
  expect?: string;
}

export interface QuestionResult {
  id: string;
  title: string;
  domain: string;
  earned: number;
  total: number;
  verdict: "correct" | "partial" | "failed";
  checks?: CheckResult[];
  selected?: number[];
  correct?: number[];
  options?: string[];
  solution?: string;
}

export interface Results {
  bankId: string;
  certification: string;
  mode: string;
  seed: string;
  elapsedSeconds: number;
  earned: number;
  total: number;
  percent: number;
  passingScore: number;
  passed: boolean;
  durationMs: number;
  questions: QuestionResult[];
  domains: { domain: string; earned: number; total: number; weightPct: number; questionCount: number }[];
}

export interface Attempt {
  id: string;
  bankId: string;
  certification: string;
  mode: string;
  seed: string;
  at: string;
  percent: number;
  passed: boolean;
  elapsedSeconds: number;
  domains?: { domain: string; earned: number; total: number }[];
  failedIds?: string[];
}

export interface UpdateStatus {
  version: string;
  latestVersion?: string;
  updateReason?: string;
  currentCommit: string;
  latestCommit: string;
  channel: string;
  profile: string;
  updateAvailable: boolean;
  canSelfUpdate: boolean;
  manualCommand?: string;
  changelog: { sha: string; message: string; date: string; author?: string }[];
  dismissedCommit?: string;
  releaseUrl?: string;
}

export interface Analytics {
  totalAttempts: number;
  passCount: number;
  passRate: number;
  currentStreak: number;
  bestScore: number;
  avgScore: number;
  recentTrend?: number[];
}

export interface SystemOverview {
  hostname: string;
  distro: string;
  kernel: string;
  uptime: string;
  users: { name: string; uid: number; gid: number; shell: string; home: string; locked: boolean }[];
  groups: { name: string; gid: number; members: string[] }[];
  units: { name: string; active: string; subState: string; enabled: boolean; loadState: string; mainPid: number }[];
  processes: { pid: number; user: string; command: string; port?: number }[];
  ufwEnabled: boolean;
  ufwDefault: string;
  ufwRules: { num: number; to: string; action: string; from: string }[];
  disks: { name: string; size: string; type: string; fsType?: string; mount?: string }[];
  vgs: { name: string; sizeGb: number; freeGb: number; pvs: string[] }[];
  lvs: { name: string; vg: string; path: string; sizeGb: number; mount?: string }[];
  mounts: { source: string; target: string; fsType: string; sizeGb: number; usedGb: number }[];
  containers: { name: string; image: string; status: string; running: boolean; ports: string }[];
  crontabs: Record<string, string[]>;
  journal: { time: string; unit: string; level: string; message: string }[];
}

async function req<T>(url: string, init?: RequestInit): Promise<T> {
  const res = await fetch(url, {
    ...init,
    headers: { "Content-Type": "application/json", ...(init?.headers || {}) },
  });
  const data = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(data.error || `HTTP ${res.status}`);
  return data as T;
}

export interface AuditEntry {
  time: string;
  user: string;
  cwd: string;
  command: string;
  exitCode: number;
}

export interface LabFileInfo {
  path: string;
  size: number;
  mode: string;
  lines: number;
}

export interface SearchHit {
  bankId: string;
  bankTitle: string;
  examType: string;
  id: string;
  title: string;
  domain: string;
  difficulty?: string;
}

export interface Recommendation {
  bankId: string;
  title: string;
  reason: string;
  avgPct: number;
}

const serverApi = {
  info: () => req<{ name: string; version: string; profile: string; runtimes?: string[]; totalTracks: number; totalTasks: number; uptimeSec?: number }>("/api/info"),
  banks: () => req<{ banks: BankSummary[] }>("/api/banks"),
  bankDetail: (id: string) => req<{ tips: string }>(`/api/banks/${id}`),
  session: () => req<SessionSnapshot>("/api/session"),
  start: (bankId: string, mode: string, seed: string, domains: string[], adaptive: boolean, extra?: { questionIds?: string[]; retryOfSeed?: string }) =>
    req<{ seed: string; questionCount: number }>("/api/session/start", {
      method: "POST",
      body: JSON.stringify({ bankId, mode, seed, domains, adaptive, ...(extra || {}) }),
    }),
  end: () => req<Results>("/api/session/end", { method: "POST" }),
  reset: () => req<{ ok: boolean }>("/api/session", { method: "DELETE" }),
  focus: (qid: string) => req<{ ok: boolean }>("/api/session/focus", { method: "PUT", body: JSON.stringify({ qid }) }),
  question: (id: string) => req<QuestionDetail>(`/api/questions/${id}`),
  hint: (id: string, n: number) => req<{ markdown: string }>(`/api/questions/${id}/hints/${n}`),
  solution: (id: string) => req<{ markdown: string }>(`/api/questions/${id}/solution`),
  answer: (id: string, selected: number[]) =>
    req<{ ok: boolean }>(`/api/questions/${id}/answer`, { method: "PUT", body: JSON.stringify({ selected }) }),
  checkOne: (id: string) => req<QuestionResult>(`/api/questions/${id}/check`, { method: "POST" }),
  runSolution: (id: string) =>
    req<{ command: string; stdout: string; stderr: string; exitCode: number; result: QuestionResult }>(`/api/questions/${id}/run-solution`, { method: "POST" }),
  checkAll: () => req<Results>("/api/questions/check-all", { method: "POST" }),
  resetOne: (id: string) => req<{ ok: boolean }>(`/api/questions/${id}/reset`, { method: "POST" }),
  results: () => req<Results>("/api/results"),
  history: () => req<{ attempts: Attempt[] }>("/api/history"),
  analytics: () => req<Analytics>("/api/analytics"),
  importHistory: (items: Attempt[]) =>
    req<{ added: number }>("/api/history/import", { method: "POST", body: JSON.stringify(items) }),
  systemOverview: () => req<SystemOverview>("/api/system/overview"),
  systemFiles: () => req<{ files: LabFileInfo[] }>("/api/system/files"),
  systemFile: (path: string) => req<{ path: string; lines: number; content: string }>(`/api/system/file?path=${encodeURIComponent(path)}`),
  systemFileDiff: (path: string) => req<{ path: string; changed: boolean; diff: string }>(`/api/system/file/diff?path=${encodeURIComponent(path)}`),
  systemDiffSummary: () => req<{ count: number; files: { path: string; added: number; removed: number }[] }>("/api/system/diff-summary"),
  systemFileSave: (path: string, content: string) =>
    req<{ ok: boolean; path: string; lines: number }>("/api/system/file", { method: "PUT", body: JSON.stringify({ path, content }) }),
  srsDue: () => req<{ items: SRSItem[] }>("/api/srs/due"),
  roadmaps: () => req<{ roadmaps: RoadmapSummary[] }>("/api/roadmaps"),
  topology: () => req<TopologyState>("/api/topology"),
  chaosInject: (scenario: string) => req<{ scenario: string; title: string; hint: string }>("/api/chaos/inject", { method: "POST", body: JSON.stringify({ scenario }) }),
  chaosHeal: () => req<{ ok: boolean }>("/api/chaos/heal", { method: "POST", body: JSON.stringify({}) }),
  systemAudit: () => req<{ entries: AuditEntry[] }>("/api/system/audit"),
  clearAudit: () => req<{ ok: boolean }>("/api/system/audit", { method: "DELETE" }),
  searchLabs: (q: string, limit = 30) => req<{ query: string; count: number; hits: SearchHit[] }>(`/api/search?q=${encodeURIComponent(q)}&limit=${limit}`),
  recommendations: () => req<{ recommendations: Recommendation[] }>("/api/recommendations"),
  systemReset: () => req<{ ok: boolean }>("/api/system/reset", { method: "POST" }),
  reference: () => req<{ items: { category: string; cmd: string; desc: string }[] }>("/api/reference"),
  guides: () => req<{ guides: StudyGuide[] }>("/api/guides"),
  clearHistory: () => req<{ ok: boolean }>("/api/history", { method: "DELETE" }),
  updateStatus: () => req<UpdateStatus>("/api/update/status"),
  updateApply: () => req<{ ok: boolean; restarting: boolean; message: string; manualCommand?: string }>("/api/update/apply", { method: "POST" }),
  updateReloadBanks: () => req<{ ok: boolean; tracks: number }>("/api/update/reload-banks", { method: "POST" }),
  updateDismiss: (commit: string) => req<{ ok: boolean }>("/api/update/dismiss", { method: "POST", body: JSON.stringify({ commit }) }),
};

export const api = {
  info: () => (isWasmMode() ? wasmApi.info() : serverApi.info()),
  banks: () => (isWasmMode() ? wasmApi.banks() : serverApi.banks()),
  bankDetail: (id: string) => (isWasmMode() ? wasmApi.bankDetail(id) : serverApi.bankDetail(id)),
  session: () => (isWasmMode() ? wasmApi.session() : serverApi.session()),
  start: (bankId: string, mode: string, seed: string, domains: string[], adaptive: boolean, extra?: { questionIds?: string[]; retryOfSeed?: string }) =>
    isWasmMode() ? wasmApi.start(bankId, mode, seed, domains, adaptive, extra) : serverApi.start(bankId, mode, seed, domains, adaptive, extra),
  end: () => (isWasmMode() ? wasmApi.end() : serverApi.end()),
  reset: () => (isWasmMode() ? wasmApi.reset() : serverApi.reset()),
  focus: (qid: string) => (isWasmMode() ? wasmApi.focus() : serverApi.focus(qid)),
  question: (id: string) => (isWasmMode() ? wasmApi.question(id) : serverApi.question(id)),
  hint: (id: string, n: number) => (isWasmMode() ? wasmApi.hint(id, n) : serverApi.hint(id, n)),
  solution: (id: string) => (isWasmMode() ? wasmApi.solution(id) : serverApi.solution(id)),
  answer: (id: string, selected: number[]) => (isWasmMode() ? wasmApi.answer(id, selected) : serverApi.answer(id, selected)),
  checkOne: (id: string) => (isWasmMode() ? wasmApi.checkOne(id) : serverApi.checkOne(id)),
  runSolution: (id: string) => (isWasmMode() ? wasmApi.runSolution(id) : serverApi.runSolution(id)),
  checkAll: () => (isWasmMode() ? wasmApi.checkAll() : serverApi.checkAll()),
  resetOne: (id: string) => (isWasmMode() ? wasmApi.resetOne(id) : serverApi.resetOne(id)),
  results: () => (isWasmMode() ? wasmApi.results() : serverApi.results()),
  history: () => (isWasmMode() ? wasmApi.history() : serverApi.history()),
  analytics: () => (isWasmMode() ? wasmApi.analytics() : serverApi.analytics()),
  importHistory: (items: Attempt[]) => (isWasmMode() ? wasmApi.importHistory(items) : serverApi.importHistory(items)),
  systemOverview: () => (isWasmMode() ? wasmApi.systemOverview() : serverApi.systemOverview()),
  systemFiles: () => (isWasmMode() ? wasmApi.systemFiles() : serverApi.systemFiles()),
  systemFile: (path: string) => (isWasmMode() ? wasmApi.systemFile(path) : serverApi.systemFile(path)),
  systemFileDiff: (path: string) => (isWasmMode() ? wasmApi.systemFileDiff(path) : serverApi.systemFileDiff(path)),
  systemDiffSummary: () => (isWasmMode() ? wasmApi.systemDiffSummary() : serverApi.systemDiffSummary()),
  systemFileSave: (path: string, content: string) => (isWasmMode() ? wasmApi.systemFileSave(path, content) : serverApi.systemFileSave(path, content)),
  srsDue: () => (isWasmMode() ? wasmApi.srsDue() : serverApi.srsDue()),
  roadmaps: () => (isWasmMode() ? wasmApi.roadmaps() : serverApi.roadmaps()),
  topology: () => (isWasmMode() ? wasmApi.topology() : serverApi.topology()),
  chaosInject: (scenario: string) => (isWasmMode() ? wasmApi.chaosInject(scenario) : serverApi.chaosInject(scenario)),
  chaosHeal: () => (isWasmMode() ? wasmApi.chaosHeal() : serverApi.chaosHeal()),
  systemAudit: () => (isWasmMode() ? wasmApi.systemAudit() : serverApi.systemAudit()),
  clearAudit: () => (isWasmMode() ? wasmApi.clearAudit() : serverApi.clearAudit()),
  searchLabs: (q: string, limit = 30) => (isWasmMode() ? wasmApi.searchLabs(q, limit) : serverApi.searchLabs(q, limit)),
  recommendations: () => (isWasmMode() ? wasmApi.recommendations() : serverApi.recommendations()),
  systemReset: () => (isWasmMode() ? wasmApi.systemReset() : serverApi.systemReset()),
  reference: () => (isWasmMode() ? wasmApi.reference() : serverApi.reference()),
  guides: () => (isWasmMode() ? wasmApi.guides() : serverApi.guides()),
  clearHistory: () => (isWasmMode() ? wasmApi.clearHistory() : serverApi.clearHistory()),
  updateStatus: () => serverApi.updateStatus(),
  updateApply: () => serverApi.updateApply(),
  updateReloadBanks: () => serverApi.updateReloadBanks(),
  updateDismiss: (commit: string) => serverApi.updateDismiss(commit),
};

export interface StudyGuide {
  id: string;
  title: string;
  category: string;
  level: string;
  readTime: string;
  summary: string;
  markdown: string;
}

export interface SRSItem {
  bankId: string;
  bankTitle: string;
  questionId: string;
  title: string;
  lastSeen: string;
  nextDue: string;
  intervalDays: number;
  streak: number;
  due: boolean;
  reason: string;
}

export interface RoadmapSummary {
  id: string;
  title: string;
  level: string;
  hours: number;
  requires?: string[];
  total: number;
  done: number;
  pct: number;
  labs: number;
  tracks: { id: string; title: string; labs: number; bestPct: number; passed: boolean }[];
}

export interface TopologyState {
  profile: string;
  nodes: { id: string; role: string; tech: string; port: number; healthy: boolean }[];
  edges: { from: string; to: string; proto: string; ok: boolean }[];
}
