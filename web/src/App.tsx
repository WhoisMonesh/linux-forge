import { useEffect, useMemo, useRef, useState } from "react";
import {
  api,
  type Analytics,
  type Attempt,
  type AuditEntry,
  type BankSummary,
  type LabFileInfo,
  type QuestionDetail,
  type QuestionResult,
  type Recommendation,
  type Results,
  type SearchHit,
  type SessionSnapshot,
  type StudyGuide,
  type SystemOverview,
} from "./api";
import { Markdown } from "./components/Markdown";
import { FileEditorModal } from "./components/FileEditorModal";
import { ReportIssueModal } from "./components/ReportIssueModal";
import { CommandPaletteModal, SettingsModal } from "./components/GlobalModals";
import { UpgradesPanel } from "./components/UpgradesPanel";
import { TerminalPane } from "./TerminalPane";
import { UpdateBanner } from "./UpdateBanner";

type Screen = "tracks" | "roadmaps" | "guides" | "mode" | "reference" | "progress";

const ROADMAPS = [
  {
    id: "linux-root",
    title: "Linux Root & SysAdmin Mastery",
    badge: "Beginner → Pro",
    summary: "Complete path from creating root/sudo users and ACLs to LVM storage, DNS, firewalling, and break/fix recovery.",
    steps: [
      { trackId: "foundations-root", note: "Root, users, sudoers, ACLs, immutable bits, links, CLI pipelines" },
      { trackId: "infra-sysadmin", note: "LVM, ext4/xfs fstab, /etc/hosts, UFW, kernel sysctl" },
      { trackId: "scripting-automation", note: "Bash & Python healthcheck, backup, logscan, audit scripts" },
      { trackId: "linux-troubleshooting", note: "310 break/fix tickets: SSH, secrets, fstab, sysctl, cron" },
      { trackId: "linux-cert-mcq", note: "140 exam-style RHCSA / LFCS / DevOps verification MCQs" },
    ],
  },
  {
    id: "middleware-web",
    title: "Middleware, Apache, Tomcat & Web Servers",
    badge: "Middleware Specialist",
    summary: "Master web proxies, JVM app servers, WSGI/Node/PHP pools, reverse proxies, and live 502/504/TLS troubleshooting.",
    steps: [
      { trackId: "apache-httpd", note: "VirtualHosts, mod_proxy, mod_ssl, mod_rewrite, security headers" },
      { trackId: "middleware-ops", note: "Nginx reverse proxy, custom systemd units, journald, cron" },
      { trackId: "tomcat-java-apps", note: "server.xml connectors, setenv.sh G1GC heap, JNDI pools, RBAC" },
      { trackId: "app-servers-middleware", note: "HAProxy, Traefik, Caddy, Gunicorn, uWSGI, PM2, PHP-FPM, Varnish" },
      { trackId: "web-troubleshooting", note: "320 break/fix labs: 502/504, syntax errors, TLS, Tomcat OOM" },
    ],
  },
  {
    id: "devops-iac",
    title: "DevOps, Ansible, Terraform & GitOps Engineer",
    badge: "Automation & IaC",
    summary: "Automate fleets, provision cloud infrastructure, containerize workloads, and ship safely via CI/CD & GitOps.",
    steps: [
      { trackId: "scripting-automation", note: "Production Bash & Python ops automation" },
      { trackId: "ansible-automation", note: "Inventories, playbooks, group_vars/vault, handlers" },
      { trackId: "terraform-iac", note: "Resources, variables, modules, workspaces, security groups" },
      { trackId: "containers-k8s-ops", note: "Dockerfiles, Compose, K8s manifests, RBAC, Helm charts" },
      { trackId: "cicd-gitops-advanced", note: "GitLab CI, Jenkinsfiles, Argo CD, Flux, Trivy gates" },
    ],
  },
  {
    id: "cloud-platform",
    title: "Cloud, Networking & Platform Engineer",
    badge: "Platform Track",
    summary: "Design multi-cloud IAM/storage, private DNS/VPN meshes, HA failover, and full-stack SRE observability.",
    steps: [
      { trackId: "networking-vpn-dns", note: "BIND9 zones, CoreDNS, WireGuard VPN, Keepalived VRRP, nftables" },
      { trackId: "cloud-aws-gcp-azure", note: "AWS IAM/S3, GCP IAM, Azure Bicep, Cloud-Init" },
      { trackId: "containers-k8s-ops", note: "Containerized workloads & Helm deployment" },
      { trackId: "databases-messaging", note: "PostgreSQL, MySQL, Redis, RabbitMQ, Kafka, Elastic" },
      { trackId: "observability-cicd", note: "Prometheus alerts, Loki pipelines, GitHub Actions, SLOs" },
    ],
  },
  {
    id: "sec-sre",
    title: "Security Hardening & Production SRE",
    badge: "Defense & Reliability",
    summary: "Lock down Linux hosts, remediate incidents under pressure, and engineer measurable SLO reliability.",
    steps: [
      { trackId: "security-hardening", note: "CIS SSH, account lockouts, SUID cleanup, auditd, fail2ban" },
      { trackId: "devops-sre", note: "Incident response, log forensics, TLS certs, Docker ops" },
      { trackId: "linux-troubleshooting", note: "Live Linux break/fix recovery drills" },
      { trackId: "web-troubleshooting", note: "Apache/Nginx/Tomcat production outage repair" },
      { trackId: "observability-cicd", note: "Prometheus alerting, logging, and SLO runbooks" },
    ],
  },
  {
    id: "platform-data-idp",
    title: "Internal Developer Platform, Data & Storage",
    badge: "Staff / Platform",
    summary: "Build self-service Backstage/Crossplane platforms, autoscaling FinOps, ZFS/RAID/DR storage, and Airflow/Spark/dbt pipelines.",
    steps: [
      { trackId: "storage-backup-dr", note: "ZFS datasets, mdadm RAID, NFS, Samba, Restic DR backups" },
      { trackId: "rhel-systemd-advanced", note: "systemd .socket/.path/.slice, tmpfiles.d, udev rules" },
      { trackId: "data-engineering-streaming", note: "Airflow DAGs, Spark submit, dbt SQL, ClickHouse, Debezium CDC" },
      { trackId: "finops-platform-idp", note: "Backstage IDP, Crossplane, KEDA, Karpenter, FinOps budgets" },
      { trackId: "sre-chaos-reliability", note: "Chaos Mesh, k6 load testing, burn-rate SLOs, game days" },
    ],
  },
  {
    id: "devsec-mesh-k8s",
    title: "DevSecOps, IAM, Service Mesh & K8s Rescue",
    badge: "Zero Trust & K8s",
    summary: "Enterprise identity, mTLS meshes, admission/runtime security, mail/edge proxies, and live Kubernetes break/fix recovery.",
    steps: [
      { trackId: "iam-ldap-sso", note: "OpenLDAP, Kerberos, SSSD, OIDC/Keycloak, PAM faillock" },
      { trackId: "service-mesh-api-gw", note: "Istio VirtualService/mTLS, Envoy, Kong, APISIX" },
      { trackId: "security-compliance-devsecops", note: "OPA Rego, Kyverno, Falco rules, AppArmor, Vault HCL" },
      { trackId: "edge-cdn-mail-voip", note: "Postfix, Dovecot, Squid, Cloudflared, Suricata IDS" },
      { trackId: "kubernetes-troubleshooting", note: "310 K8s break/fix labs: CrashLoop, ImagePull, OOM, RBAC" },
    ],
  },
];

interface UserSettings {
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

const DEFAULT_SETTINGS: UserSettings = {
  showHints: true,
  showSolution: true,
  showRunSolution: true,
  showDocsLinks: true,
  showResetButtons: true,
  showFileInspectorBtns: true,
  showQuickChips: true,
  autoCheckAfterReset: false,
  compactCards: false,
  terminalFontSize: 13.5,
};

const STRICT_EXAM_SETTINGS: UserSettings = {
  showHints: false,
  showSolution: false,
  showRunSolution: false,
  showDocsLinks: true,
  showResetButtons: false,
  showFileInspectorBtns: false,
  showQuickChips: false,
  autoCheckAfterReset: false,
  compactCards: false,
  terminalFontSize: 13.5,
};

function fmtClock(sec: number): string {
  const m = Math.floor(sec / 60);
  const s = sec % 60;
  return `${m}:${String(s).padStart(2, "0")}`;
}

export function App() {
  const [screen, setScreen] = useState<Screen>("tracks");
  const [theme, setTheme] = useState<"dark" | "light">(() => (localStorage.getItem("lf.theme") as "dark" | "light") || "dark");
  const [banks, setBanks] = useState<BankSummary[]>([]);
  const [info, setInfo] = useState<{ totalTracks: number; totalTasks: number; profile: string; runtimes?: string[]; containerActive?: boolean; containerEngine?: string; uptimeSec?: number } | null>(null);
  const [recs, setRecs] = useState<Recommendation[]>([]);
  const [labFiles, setLabFiles] = useState<LabFileInfo[]>([]);
  const [auditLog, setAuditLog] = useState<AuditEntry[]>([]);
  const [fileModal, setFileModal] = useState<{ path: string; lines: number; content: string } | null>(null);
  const [searchHits, setSearchHits] = useState<SearchHit[]>([]);
  const [quickCmd, setQuickCmd] = useState<{ text: string; seq: number } | null>(null);
  const [session, setSession] = useState<SessionSnapshot>({ state: "idle", durationSeconds: 0 });
  const [results, setResults] = useState<Results | null>(null);
  const [history, setHistory] = useState<Attempt[]>([]);
  const [analytics, setAnalytics] = useState<Analytics | null>(null);
  const [refs, setRefs] = useState<{ category: string; cmd: string; desc: string }[]>([]);
  const [guides, setGuides] = useState<StudyGuide[]>([]);
  const [activeGuideId, setActiveGuideId] = useState("users-root-sudo");
  const [guideQuery, setGuideQuery] = useState("");
  const [refCat, setRefCat] = useState("all");
  const [refQuery, setRefQuery] = useState("");
  const [bookmarks, setBookmarks] = useState<{ key: string; bankId: string; qid: string; title: string }[]>(() => {
    try { return JSON.parse(localStorage.getItem("lf.bookmarks") || "[]"); } catch { return []; }
  });
  const [levelFilter, setLevelFilter] = useState("all");
  const [catFilter, setCatFilter] = useState("all");
  const [trackQuery, setTrackQuery] = useState("");
  const [paletteOpen, setPaletteOpen] = useState(false);
  const [paletteQuery, setPaletteQuery] = useState("");
  const [helpOpen, setHelpOpen] = useState(false);
  const [settingsOpen, setSettingsOpen] = useState(false);
  const [settings, setSettings] = useState<UserSettings>(() => {
    try {
      return { ...DEFAULT_SETTINGS, ...(JSON.parse(localStorage.getItem("lf.settings") || "{}") as Partial<UserSettings>) };
    } catch {
      return DEFAULT_SETTINGS;
    }
  });
  useEffect(() => {
    localStorage.setItem("lf.settings", JSON.stringify(settings));
  }, [settings]);
  const updateSetting = <K extends keyof UserSettings>(k: K, v: UserSettings[K]) =>
    setSettings((prev) => ({ ...prev, [k]: v }));
  const [notesOpen, setNotesOpen] = useState(false);
  const [noteText, setNoteText] = useState("");
  const [copiedCmd, setCopiedCmd] = useState("");
  const [selectedBankId, setSelectedBankId] = useState<string | null>(null);
  const [pickedDomains, setPickedDomains] = useState<string[]>([]);
  const [seed, setSeed] = useState("");
  const [adaptive, setAdaptive] = useState(true);
  const [starting, setStarting] = useState(false);
  const [error, setError] = useState("");
  const [toast, setToast] = useState("");

  // Active exam state
  const [activeQ, setActiveQ] = useState(0);
  const [qDetail, setQDetail] = useState<QuestionDetail | null>(null);
  const [viewed, setViewed] = useState<Set<string>>(new Set());
  const [flagged, setFlagged] = useState<Set<string>>(new Set());
  const [checkMap, setCheckMap] = useState<Record<string, "correct" | "partial" | "failed">>({});
  const [hint, setHint] = useState("");
  const [hintLevel, setHintLevel] = useState(0);
  const [paused, setPaused] = useState(false);
  const [pausedOffset, setPausedOffset] = useState(0);
  const pausedAtRef = useRef<number | null>(null);
  const [changedCount, setChangedCount] = useState(0);
  const [changedFiles, setChangedFiles] = useState<{ path: string; added: number; removed: number }[]>([]);
  const [changedOpen, setChangedOpen] = useState(false);
  const [reportOpen, setReportOpen] = useState(false);

  const refreshDiffSummary = () => {
    api.systemDiffSummary().then((r) => { setChangedCount(r.count); setChangedFiles(r.files || []); }).catch(() => {});
  };
  const [solution, setSolution] = useState("");
  const [runOut, setRunOut] = useState<{ stdout: string; stderr: string; exitCode: number } | null>(null);
  const [runningSol, setRunningSol] = useState(false);
  const [liveCheck, setLiveCheck] = useState<QuestionResult | null>(null);
  const [rightTab, setRightTab] = useState<"terminal" | "system" | "ref">("terminal");
  const [sysOv, setSysOv] = useState<SystemOverview | null>(null);
  const [tipsMd, setTipsMd] = useState("");
  const [tipsOpen, setTipsOpen] = useState(false);
  const [paneWidth, setPaneWidth] = useState(460);
  const [tick, setTick] = useState(0);
  const dragging = useRef(false);
  const fileRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    document.documentElement.setAttribute("data-theme", theme);
    localStorage.setItem("lf.theme", theme);
  }, [theme]);

  const refresh = async () => {
    const [b, s, h, a, inf, rf, gd, rc] = await Promise.all([
      api.banks(),
      api.session(),
      api.history(),
      api.analytics(),
      api.info(),
      api.reference(),
      api.guides(),
      api.recommendations(),
    ]);
    setBanks(b.banks);
    setSession(s);
    setHistory(h.attempts);
    setAnalytics(a);
    setInfo(inf);
    setRefs(rf.items);
    setGuides(gd.guides);
    setRecs(rc.recommendations || []);
    if (s.state === "ended") {
      api.results().then(setResults).catch(() => {});
    }
  };

  useEffect(() => {
    refresh().catch((e) => setError(e.message));
  }, []);

  useEffect(() => {
    if (session.state !== "running") return;
    const t = setInterval(() => setTick((x) => x + 1), 1000);
    return () => clearInterval(t);
  }, [session.state]);

  useEffect(() => {
    if (session.state !== "running" || rightTab !== "system") return;
    const load = () => {
      api.systemOverview().then(setSysOv).catch(() => {});
      api.systemFiles().then((r) => setLabFiles(r.files || [])).catch(() => {});
      api.systemAudit().then((r) => setAuditLog(r.entries || [])).catch(() => {});
    };
    load();
    const t = setInterval(load, 4000);
    return () => clearInterval(t);
  }, [session.state, rightTab]);

  useEffect(() => {
    if (!paletteOpen || paletteQuery.trim().length < 2) {
      setSearchHits([]);
      return;
    }
    const t = setTimeout(() => {
      api.searchLabs(paletteQuery.trim(), 12).then((r) => setSearchHits(r.hits || [])).catch(() => {});
    }, 150);
    return () => clearTimeout(t);
  }, [paletteOpen, paletteQuery]);

  const extractLabFiles = (md?: string): string[] => {
    if (!md) return [];
    const seen = new Set<string>();
    const out: string[] = [];
    for (const raw of md.match(/\/(?:opt|etc|usr\/local\/bin|var\/www|var\/log|srv|home|root|tmp)\/[A-Za-z0-9_.\-/]+/g) || []) {
      const clean = raw.replace(/[.,:;)`'"]+$/, "");
      if (clean && !clean.endsWith("/") && !seen.has(clean)) {
        seen.add(clean);
        out.push(clean);
      }
    }
    return out;
  };

  const openFilePreview = (p: string) => {
    api.systemFile(p).then((res) => setFileModal(res)).catch((e) => setToast(`Cannot open ${p}: ${e.message}`));
  };

  const detectTargetPath = (md: string): string | null => extractLabFiles(md)[0] || null;

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === "k") {
        e.preventDefault();
        setPaletteOpen((v) => !v);
        setPaletteQuery("");
        return;
      }
      if (e.key === "Escape") {
        setPaletteOpen(false);
        setHelpOpen(false);
        setSettingsOpen(false);
        setReportOpen(false);
        setChangedOpen(false);
        setFileModal(null);
        return;
      }
      if ((e.target as HTMLElement)?.closest("input, textarea, .term-box")) return;
      if (e.key === "?") {
        setHelpOpen((v) => !v);
      } else if (session.state === "running") {
        if (e.key === "[") setActiveQ((x) => Math.max(0, x - 1));
        else if (e.key === "]") setActiveQ((x) => Math.min((session.questions?.length || 1) - 1, x + 1));
        else if (e.key === "f" && session.questions?.[activeQ]) {
          const id = session.questions[activeQ].id;
          setFlagged((p) => {
            const n = new Set(p);
            n.has(id) ? n.delete(id) : n.add(id);
            return n;
          });
        } else if (e.key === "t" && session.bankId) {
          openTips(session.bankId);
        }
      }
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [session.state, session.questions, activeQ, session.bankId]);

  const currentMeta = session.questions?.[activeQ];

  useEffect(() => {
    if (session.state !== "running" || !currentMeta) return;
    setHint("");
    setHintLevel(0);
    setSolution("");
    setRunOut(null);
    setLiveCheck(null);
    setNoteText(localStorage.getItem(`lf.note.${session.seed}.${currentMeta.id}`) || "");
    setViewed((prev) => new Set(prev).add(currentMeta.id));
    api.question(currentMeta.id).then(setQDetail).catch((e) => setError(e.message));
    api.focus(currentMeta.id)
      .then(() => {
        if (session.examType === "hands-on") {
          refreshDiffSummary();
          if (rightTab === "system") {
            api.systemOverview().then(setSysOv).catch(() => {});
            api.systemFiles().then((r) => setLabFiles(r.files || [])).catch(() => {});
          }
        }
      })
      .catch(() => {});
  }, [session.state, currentMeta?.id]);

  useEffect(() => {
    const onMove = (e: MouseEvent) => {
      if (dragging.current) setPaneWidth(Math.min(760, Math.max(300, e.clientX)));
    };
    const onUp = () => {
      dragging.current = false;
      document.body.style.cursor = "";
    };
    window.addEventListener("mousemove", onMove);
    window.addEventListener("mouseup", onUp);
    return () => {
      window.removeEventListener("mousemove", onMove);
      window.removeEventListener("mouseup", onUp);
    };
  }, []);

  const trackCategory = (b: BankSummary): string => {
    const id = b.id;
    if (["foundations-root", "infra-sysadmin", "rhel-systemd-advanced", "storage-backup-dr", "networking-vpn-dns", "edge-cdn-mail-voip"].includes(id)) return "linux";
    if (["middleware-ops", "apache-httpd", "tomcat-java-apps", "app-servers-middleware", "databases-messaging"].includes(id)) return "middleware";
    if (["web-troubleshooting", "linux-troubleshooting", "kubernetes-troubleshooting"].includes(id)) return "troubleshooting";
    if (["ansible-automation", "terraform-iac", "cicd-gitops-advanced", "scripting-automation", "devops-sre"].includes(id)) return "iac";
    if (["cloud-aws-gcp-azure", "containers-k8s-ops", "service-mesh-api-gw", "finops-platform-idp", "data-engineering-streaming", "observability-cicd", "sre-chaos-reliability"].includes(id)) return "cloud";
    if (["security-hardening", "iam-ldap-sso", "security-compliance-devsecops"].includes(id)) return "security";
    return "quiz";
  };

  const selectedBank = useMemo(() => banks.find((b) => b.id === selectedBankId) || null, [banks, selectedBankId]);
  const filteredBanks = useMemo(
    () =>
      banks.filter((b) => {
        const lvlOk = levelFilter === "all" || (b.level || "").toLowerCase() === levelFilter;
        const catOk = catFilter === "all" || trackCategory(b) === catFilter;
        const q = trackQuery.trim().toLowerCase();
        const qOk = !q || b.title.toLowerCase().includes(q) || (b.description || "").toLowerCase().includes(q) || b.certification.toLowerCase().includes(q);
        return lvlOk && catOk && qOk;
      }),
    [banks, levelFilter, catFilter, trackQuery]
  );

  const paletteMatches = useMemo(() => {
    const q = paletteQuery.trim().toLowerCase();
    const items = [
      { kind: "Nav", label: "Browse All Tracks (30)", action: () => { setScreen("tracks"); setPaletteOpen(false); } },
      { kind: "Nav", label: "Open Career Roadmaps (7)", action: () => { setScreen("roadmaps"); setPaletteOpen(false); } },
      { kind: "Nav", label: "Open Study Guides Library (12)", action: () => { setScreen("guides"); setPaletteOpen(false); } },
      { kind: "Nav", label: "Open Quick Reference", action: () => { setScreen("reference"); setPaletteOpen(false); } },
      { kind: "Nav", label: "Open Progress Dashboard", action: () => { setScreen("progress"); setPaletteOpen(false); } },
      { kind: "UI", label: `Toggle Theme (${theme === "dark" ? "Switch to Light" : "Switch to Dark"})`, action: () => { setTheme((t) => (t === "dark" ? "light" : "dark")); setPaletteOpen(false); } },
      ...guides.map((g) => ({
        kind: "Guide",
        label: g.title,
        action: () => { setActiveGuideId(g.id); setScreen("guides"); setPaletteOpen(false); },
      })),
      ...banks.map((b) => ({
        kind: `${b.questionCount} labs`,
        label: b.title,
        action: () => {
          setSelectedBankId(b.id);
          setPickedDomains([]);
          setSeed("");
          setScreen("mode");
          setPaletteOpen(false);
        },
      })),
    ];
    if (!q) return items.slice(0, 14);
    return items.filter((it) => it.label.toLowerCase().includes(q) || it.kind.toLowerCase().includes(q)).slice(0, 16);
  }, [banks, paletteQuery, theme]);

  const copyCmd = (cmd: string) => {
    navigator.clipboard?.writeText(cmd);
    setCopiedCmd(cmd);
    setTimeout(() => setCopiedCmd(""), 1400);
  };
  const refCategories = useMemo(() => ["all", ...Array.from(new Set(refs.map((r) => r.category)))], [refs]);
  const filteredRefs = useMemo(() => {
    const q = refQuery.trim().toLowerCase();
    return refs.filter((r) => {
      const catOk = refCat === "all" || r.category === refCat;
      const qOk = !q || r.cmd.toLowerCase().includes(q) || r.desc.toLowerCase().includes(q) || r.category.toLowerCase().includes(q);
      return catOk && qOk;
    });
  }, [refs, refQuery, refCat]);
  const filteredGuides = useMemo(() => {
    const q = guideQuery.trim().toLowerCase();
    if (!q) return guides;
    return guides.filter((g) => g.title.toLowerCase().includes(q) || g.summary.toLowerCase().includes(q) || g.category.toLowerCase().includes(q));
  }, [guides, guideQuery]);
  const activeGuide = useMemo(() => guides.find((g) => g.id === activeGuideId) || guides[0] || null, [guides, activeGuideId]);
  const toggleBookmark = (bankId: string, qid: string, title: string) => {
    const key = `${bankId}/${qid}`;
    setBookmarks((prev) => {
      const exists = prev.some((b) => b.key === key);
      const next = exists ? prev.filter((b) => b.key !== key) : [{ key, bankId, qid, title }, ...prev];
      localStorage.setItem("lf.bookmarks", JSON.stringify(next));
      return next;
    });
  };

  const bestByBank = useMemo(() => {
    const m: Record<string, { count: number; best: number; passed: boolean }> = {};
    for (const a of history) {
      const c = m[a.bankId] || { count: 0, best: 0, passed: false };
      c.count++;
      if (a.percent > c.best) c.best = a.percent;
      if (a.passed) c.passed = true;
      m[a.bankId] = c;
    }
    return m;
  }, [history]);

  const startSession = async (mode: "training" | "mastery" | "exam") => {
    if (!selectedBank) return;
    setStarting(true);
    setError("");
    try {
      await api.start(selectedBank.id, mode, seed.trim(), pickedDomains, adaptive);
      setActiveQ(0);
      setViewed(new Set());
      setFlagged(new Set());
      setCheckMap({});
      setResults(null);
      setRightTab("terminal");
      await refresh();
    } catch (e: unknown) {
      setError(e instanceof Error ? e.message : String(e));
    } finally {
      setStarting(false);
    }
  };

  const endExam = async () => {
    try {
      const r = await api.end();
      setResults(r);
      await refresh();
    } catch (e: unknown) {
      setError(e instanceof Error ? e.message : String(e));
    }
  };

  const backToLobby = async () => {
    await api.reset();
    setResults(null);
    setQDetail(null);
    setScreen("tracks");
    await refresh();
  };

  const runCheckAll = async () => {
    setToast("Grading all tasks in parallel...");
    try {
      const r = await api.checkAll();
      const map: Record<string, "correct" | "partial" | "failed"> = {};
      let ok = 0;
      for (const q of r.questions) {
        map[q.id] = q.verdict;
        if (q.verdict === "correct") ok++;
      }
      setCheckMap(map);
      setToast(`Check All: ${ok}/${r.questions.length} passed (${r.percent}%)`);
    } catch (e: unknown) {
      setToast(e instanceof Error ? e.message : String(e));
    }
  };

  const downloadMarkdownReport = (r: Results) => {
    const lines = [
      `# linux-forge Lab Report — ${r.certification}`,
      ``,
      `- **Track:** \`${r.bankId}\``,
      `- **Mode:** ${r.mode}`,
      `- **Seed:** \`${r.seed}\``,
      `- **Score:** ${r.percent}% (${r.passed ? "PASSED" : "NEEDS PRACTICE"}, threshold ${r.passingScore}%)`,
      `- **Points:** ${r.earned}/${r.total}`,
      ``,
      `## Task Breakdown`,
      ...r.questions.map((q) => `- **${q.id} — ${q.title}**: ${q.verdict.toUpperCase()} (${q.earned}/${q.total})`),
    ];
    const blob = new Blob([lines.join("\n")], { type: "text/markdown" });
    const a = document.createElement("a");
    a.href = URL.createObjectURL(blob);
    a.download = `linux-forge-${r.bankId}-${r.seed}.md`;
    a.click();
  };

  const openTips = async (bankId: string) => {
    const d = await api.bankDetail(bankId);
    setTipsMd(d.tips || "No tips available.");
    setTipsOpen(true);
  };

  const toggleOption = async (idx: number) => {
    if (!qDetail) return;
    const prev = session.answers?.[qDetail.id] || [];
    const next = qDetail.multi ? (prev.includes(idx) ? prev.filter((x) => x !== idx) : [...prev, idx]) : [idx];
    await api.answer(qDetail.id, next);
    setSession((s) => ({ ...s, answers: { ...(s.answers || {}), [qDetail.id]: next } }));
  };

  // Running timer (freeze display cleanly while paused)
  let clockText = "Untimed";
  let timerCls = "timer";
  if (session.state === "running" && session.durationSeconds > 0 && session.startedAt) {
    const nowMs = paused && pausedAtRef.current ? pausedAtRef.current : Date.now();
    const elapsed = Math.max(0, Math.floor((nowMs - new Date(session.startedAt).getTime()) / 1000) - pausedOffset) + tick * 0;
    const rem = Math.max(0, session.durationSeconds - elapsed);
    clockText = paused ? `PAUSED ${fmtClock(rem)}` : fmtClock(rem);
    if (rem <= 300) timerCls += " danger";
    else if (rem <= 900) timerCls += " warn";
  }

  const renderGlobalModals = () => {
    const activeLabFiles = extractLabFiles(qDetail?.markdown);
    const activeLabSet = new Set(activeLabFiles);
    const labScopedChanged =
      session.state === "running" && qDetail && activeLabFiles.length > 0
        ? changedFiles.filter((cf) => activeLabSet.has(cf.path))
        : changedFiles;
    return (
    <>
      <CommandPaletteModal
        open={paletteOpen}
        query={paletteQuery}
        onQuery={setPaletteQuery}
        matches={paletteMatches}
        searchHits={searchHits}
        totalTasks={info?.totalTasks || 7242}
        onClose={() => setPaletteOpen(false)}
        onPickLab={(bankId) => {
          setSelectedBankId(bankId);
          setPickedDomains([]);
          setSeed("");
          setScreen("mode");
        }}
      />
      {fileModal && (
        <FileEditorModal
          file={fileModal}
          labLabel={session.state === "running" ? qDetail?.id : undefined}
          labFiles={activeLabFiles}
          onSelectPath={(p) => openFilePreview(p)}
          onClose={() => setFileModal(null)}
          onToast={setToast}
          onSaved={(p, content, lines) => {
            setFileModal({ path: p, content, lines });
            api.systemFiles().then((r) => setLabFiles(r.files || [])).catch(() => {});
            api.systemDiffSummary().then((r) => { setChangedCount(r.count); setChangedFiles(r.files || []); }).catch(() => {});
          }}
          onRecheck={
            qDetail
              ? () => {
                  api.checkOne(qDetail.id).then((r) => {
                    setLiveCheck(r);
                    setCheckMap((m) => ({ ...m, [qDetail.id]: r.verdict }));
                    setToast(`Re-checked ${qDetail.id}: ${r.verdict.toUpperCase()} (${r.earned}/${r.total})`);
                  });
                }
              : undefined
          }
        />
      )}
      <SettingsModal
        open={settingsOpen}
        settings={settings}
        defaults={DEFAULT_SETTINGS}
        strictExam={STRICT_EXAM_SETTINGS}
        theme={theme}
        onUpdate={updateSetting}
        onReplace={setSettings}
        onTheme={setTheme}
        onToast={setToast}
        onClose={() => setSettingsOpen(false)}
      />
      <ReportIssueModal
        open={reportOpen}
        onClose={() => setReportOpen(false)}
        context={{ session, question: qDetail, liveCheck, profile: info?.profile }}
      />
      {changedOpen && (
        <div className="modal-bg" onClick={() => setChangedOpen(false)}>
          <div className="modal" style={{ maxWidth: 620 }} onClick={(e) => e.stopPropagation()}>
            <div className="row" style={{ marginBottom: "0.6rem" }}>
              <strong>{session.state === "running" && qDetail ? `Lab Files — ${qDetail.id} (${labScopedChanged.length} modified)` : `Modified Lab Files (${labScopedChanged.length})`}</strong>
              <div className="spacer" />
              <button className="btn btn-sm" onClick={refreshDiffSummary}>Refresh</button>
              <button className="btn btn-sm" onClick={() => setChangedOpen(false)}>Close</button>
            </div>
            {labScopedChanged.length === 0 ? (
              <p style={{ color: "var(--muted)", margin: 0 }}>No files modified from initial staged state yet.</p>
            ) : (
              <div style={{ display: "grid", gap: "0.4rem" }}>
                {labScopedChanged.map((cf) => (
                  <div key={cf.path} className="row" style={{ justifyContent: "space-between", padding: "0.45rem 0.65rem", border: "1px solid rgba(148,163,184,0.2)", borderRadius: 8 }}>
                    <code>{cf.path}</code>
                    <div className="row" style={{ gap: "0.4rem" }}>
                      <span style={{ color: "#34d399", fontSize: 12 }}>+{cf.added}</span>
                      <span style={{ color: "#f87171", fontSize: 12 }}>-{cf.removed}</span>
                      <button className="btn btn-sm btn-primary" onClick={() => { setChangedOpen(false); openFilePreview(cf.path); }}>Open</button>
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      )}
      <UpdateBanner />
    </>
    );
  };

  // ==================== ACTIVE LAB / EXAM ====================
  if (session.state === "running") {
    return (
      <div className="exam-wrap">
        <header className="topbar">
          <div className="row">
            <span className="brand-badge">$_</span>
            <strong>{session.bankTitle}</strong>
            <span className="pill pill-green">{session.mode}</span>
            <span className="pill pill-cyan">seed: {session.seed}</span>
            {session.retryOfSeed && <span className="pill pill-amber">retry · fresh names</span>}
          </div>
          <div className="row">
            {toast && <span className="pill pill-amber">{toast}</span>}
            <span className={timerCls}>{clockText}</span>
            {session.durationSeconds > 0 && (
              <button
                className="btn btn-sm btn-ghost"
                title="Pause / Resume Timer"
                onClick={() => {
                  if (!paused) {
                    pausedAtRef.current = Date.now();
                    setPaused(true);
                  } else {
                    if (pausedAtRef.current) {
                      setPausedOffset((o) => o + Math.round((Date.now() - pausedAtRef.current!) / 1000));
                      pausedAtRef.current = null;
                    }
                    setPaused(false);
                  }
                }}
              >
                {paused ? "▶" : "⏸"}
              </button>
            )}
            {changedCount > 0 && (
              <button className="btn btn-sm" title="View all modified lab files" onClick={() => { refreshDiffSummary(); setChangedOpen(true); }}>
                Δ {changedCount} changed
              </button>
            )}
            <button className="btn btn-sm btn-ghost" onClick={() => { setPaletteOpen(true); setPaletteQuery(""); }} title="Command Palette (Cmd/Ctrl+K)">⌘K</button>
            <button className="btn btn-sm btn-ghost" onClick={() => setNotesOpen((v) => !v)} title="Task Scratchpad">Notes</button>
            <button className="btn btn-sm btn-ghost" onClick={() => setSettingsOpen(true)} title="Customize Settings">⚙ Settings</button>
            <button className="btn btn-sm btn-ghost" onClick={() => setHelpOpen(true)} title="Shortcuts (?)">?</button>
            {session.bankId && (
              <button className="btn btn-sm" onClick={() => openTips(session.bankId!)}>Cheat Sheet</button>
            )}
            <button className="btn btn-sm btn-ghost" onClick={() => setTheme((t) => (t === "dark" ? "light" : "dark"))}>
              {theme === "dark" ? "☀" : "☾"}
            </button>
            <button className="btn btn-sm btn-danger" onClick={endExam}>End &amp; Grade</button>
          </div>
        </header>

        {session.examType === "hands-on" ? (
          <div className="exam-body">
            <aside className="left-pane" style={{ width: paneWidth }}>
              <div className="q-strip">
                {session.questions?.map((q, i) => (
                  <button
                    key={q.id}
                    className={[
                      "q-btn",
                      i === activeQ ? "active" : "",
                      viewed.has(q.id) ? "viewed" : "",
                      flagged.has(q.id) ? "flagged" : "",
                      checkMap[q.id] === "correct" ? "ok" : checkMap[q.id] === "failed" ? "bad" : "",
                    ].join(" ")}
                    onClick={() => setActiveQ(i)}
                  >
                    {i + 1}
                  </button>
                ))}
                <div className="spacer" />
                {currentMeta && session.bankId && (
                  <button
                    className={`btn btn-sm ${bookmarks.some((b) => b.key === `${session.bankId}/${currentMeta.id}`) ? "btn-primary" : ""}`}
                    onClick={() => toggleBookmark(session.bankId!, currentMeta.id, currentMeta.title)}
                    title="Bookmark task for later review"
                  >
                    {bookmarks.some((b) => b.key === `${session.bankId}/${currentMeta.id}`) ? "🔖" : "☆ Save"}
                  </button>
                )}
                {currentMeta && (
                  <button
                    className={`btn btn-sm ${flagged.has(currentMeta.id) ? "btn-warn" : ""}`}
                    onClick={() =>
                      setFlagged((p) => {
                        const n = new Set(p);
                        n.has(currentMeta.id) ? n.delete(currentMeta.id) : n.add(currentMeta.id);
                        return n;
                      })
                    }
                  >
                    {flagged.has(currentMeta.id) ? "★" : "☆"}
                  </button>
                )}
                {currentMeta && (
                  <button className="btn btn-sm" title="Report a bug or issue with this lab on GitHub" onClick={() => setReportOpen(true)}>
                    ⚑ Report Issue
                  </button>
                )}
              </div>

              {qDetail && (
                <div className="q-content">
                  <div className="row">
                    <span className="pill pill-green">{qDetail.domain}</span>
                    <span className="pill">{qDetail.weight} pts</span>
                  </div>
                  {qDetail.params && Object.keys(qDetail.params).length > 0 && (
                    <div className="params-bar">
                      <strong>Seeded:</strong>
                      {Object.entries(qDetail.params).map(([k, v]) => (
                        <span key={k}>
                          {k}=<strong>{v}</strong>
                        </span>
                      ))}
                    </div>
                  )}
                  {notesOpen && currentMeta && (
                    <div className="callout">
                      <div className="row" style={{ marginBottom: "0.35rem" }}>
                        <strong style={{ fontSize: "0.8rem" }}>Scratchpad ({currentMeta.id})</strong>
                        <span style={{ fontSize: "0.72rem", color: "var(--muted)" }}>auto-saved locally</span>
                      </div>
                      <textarea
                        className="input"
                        rows={3}
                        style={{ width: "100%", resize: "vertical" }}
                        value={noteText}
                        onChange={(e) => {
                          setNoteText(e.target.value);
                          localStorage.setItem(`lf.note.${session.seed}.${currentMeta.id}`, e.target.value);
                        }}
                        placeholder="Jot IPs, configs, paths, or commands..."
                      />
                    </div>
                  )}
                  <Markdown content={qDetail.markdown} />

                  {settings.showDocsLinks && qDetail.docs && qDetail.docs.length > 0 && (
                    <div className="row">
                      {qDetail.docs.map((d) => (
                        <a key={d.url} href={d.url} target="_blank" rel="noreferrer" className="pill pill-cyan" style={{ textDecoration: "none" }}>
                          {d.label} ↗
                        </a>
                      ))}
                    </div>
                  )}

                  {session.helpAllowed && (
                    <div className="row" style={{ paddingTop: "0.4rem" }}>
                      {settings.showHints && (
                        <button
                          className="btn btn-sm"
                          onClick={async () => {
                            const maxH = Math.max(currentMeta?.hintCount || 3, 1);
                            const next = Math.min(hintLevel + 1, maxH);
                            const h = await api.hint(qDetail.id, next);
                            setHintLevel(next);
                            setHint((prev) => (prev && next > 1 ? `${prev}\n\n---\n\n${h.markdown}` : h.markdown));
                          }}
                        >
                          {hintLevel === 0 ? "Hint" : hintLevel < (currentMeta?.hintCount || 3) ? `Next Hint (${hintLevel}/${currentMeta?.hintCount || 3})` : `Hints (${hintLevel}/${currentMeta?.hintCount || 3})`}
                        </button>
                      )}
                      {settings.showSolution && (
                        <button className="btn btn-sm" onClick={() => api.solution(qDetail.id).then((s) => setSolution(s.markdown))}>Solution</button>
                      )}
                      <button
                        className="btn btn-sm btn-primary"
                        onClick={() =>
                          api.checkOne(qDetail.id).then((r) => {
                            setLiveCheck(r);
                            setCheckMap((m) => ({ ...m, [qDetail.id]: r.verdict }));
                            refreshDiffSummary();
                          })
                        }
                      >
                        Check Task
                      </button>
                      <button className="btn btn-sm" onClick={runCheckAll}>Check All</button>
                      {settings.showResetButtons && (
                        <button
                          className="btn btn-sm"
                          onClick={() => {
                            api.resetOne(qDetail.id).then(() => {
                              setToast(`Re-seeded ${qDetail.id}`);
                              if (settings.autoCheckAfterReset) {
                                api.checkOne(qDetail.id).then((r) => {
                                  setLiveCheck(r);
                                  setCheckMap((m) => ({ ...m, [qDetail.id]: r.verdict }));
                                  refreshDiffSummary();
                                });
                              }
                            });
                          }}
                        >
                          Reset Task
                        </button>
                      )}
                      {settings.showFileInspectorBtns && (() => {
                        const files = extractLabFiles(qDetail.markdown);
                        const tp = files[0];
                        return tp ? (
                          <>
                            <button className="btn btn-sm" onClick={() => openFilePreview(tp)} title={`Inspect ${files.length} lab file(s)`}>
                              Inspect File{files.length > 1 ? ` (${files.length})` : ""}
                            </button>
                            <button className="btn btn-sm btn-ghost" onClick={() => { setRightTab("terminal"); setQuickCmd({ text: `cat ${tp}`, seq: Date.now() }); }}>
                              cat in term
                            </button>
                          </>
                        ) : null;
                      })()}
                    </div>
                  )}

                  {settings.showHints && hint && (
                    <div className="callout callout-warn">
                      <strong>Hint</strong>
                      <Markdown content={hint} />
                    </div>
                  )}
                  {settings.showSolution && solution && (
                    <div className="callout callout-ok">
                      <div className="row" style={{ marginBottom: "0.35rem" }}>
                        <strong>Solution</strong>
                        <div className="spacer" />
                        {settings.showRunSolution && (
                          <>
                            <button
                              className="btn btn-sm btn-primary"
                              disabled={runningSol}
                              onClick={() => {
                                setRunningSol(true);
                                api.runSolution(qDetail.id)
                                  .then((res) => {
                                    setRunOut({ stdout: res.stdout, stderr: res.stderr, exitCode: res.exitCode });
                                    if (res.result) {
                                      setLiveCheck(res.result);
                                      setCheckMap((m) => ({ ...m, [qDetail.id]: res.result.verdict }));
                                    }
                                    refreshDiffSummary();
                                    setToast(`Solution ran (exit ${res.exitCode})`);
                                  })
                                  .catch((e) => setToast(`Run failed: ${e.message}`))
                                  .finally(() => setRunningSol(false));
                              }}
                            >
                              {runningSol ? "Running..." : "▶ Run & Verify"}
                            </button>
                            <button
                              className="btn btn-sm"
                              onClick={() => {
                                const m = solution.match(/```bash\s*\n([\s\S]*?)```/);
                                if (m) {
                                  setRightTab("terminal");
                                  setQuickCmd({ text: m[1].trim(), seq: Date.now() });
                                }
                              }}
                            >
                              Run in Terminal
                            </button>
                          </>
                        )}
                      </div>
                      <Markdown content={solution} />
                      {runOut && (
                        <pre style={{ background: "#070b10", color: "#e6edf3", padding: "0.65rem", borderRadius: 6, marginTop: "0.5rem", fontSize: 12, overflow: "auto", maxHeight: 200 }}>
                          {`$ exit ${runOut.exitCode}\n${runOut.stdout}${runOut.stderr ? `\n[stderr]\n${runOut.stderr}` : ""}`.trim()}
                        </pre>
                      )}
                    </div>
                  )}
                  {liveCheck && (
                    <div className={`callout ${liveCheck.verdict === "correct" ? "callout-ok" : "callout-err"}`}>
                      <strong>
                        {liveCheck.verdict.toUpperCase()} — {liveCheck.earned}/{liveCheck.total} pts
                      </strong>
                      {liveCheck.checks?.map((c) => (
                        <div key={c.id} className={`check-line ${c.passed ? "pass" : "fail"}`}>
                          <span>{c.passed ? "✓" : "✗"}</span>
                          <span>
                            <strong>{c.desc}:</strong> {c.message}
                          </span>
                        </div>
                      ))}
                    </div>
                  )}
                </div>
              )}
            </aside>

            <div
              className="resizer"
              onMouseDown={() => {
                dragging.current = true;
                document.body.style.cursor = "col-resize";
              }}
            />

            <section className="right-pane">
              <div className="right-tabs">
                <button className={`btn btn-sm ${rightTab === "terminal" ? "btn-primary" : "btn-ghost"}`} onClick={() => setRightTab("terminal")}>
                  Root Terminal (xterm.js)
                </button>
                <button className={`btn btn-sm ${rightTab === "system" ? "btn-primary" : "btn-ghost"}`} onClick={() => setRightTab("system")}>
                  System Inspector
                </button>
                <button className={`btn btn-sm ${rightTab === "ref" ? "btn-primary" : "btn-ghost"}`} onClick={() => setRightTab("ref")}>
                  Quick Reference
                </button>
                <div className="spacer" />
                {settings.showResetButtons && (
                  <button
                    className="btn btn-sm btn-ghost"
                    onClick={() => {
                      api.systemReset().then(() => { setToast("Sandbox reset to clean baseline"); refreshDiffSummary(); });
                    }}
                  >
                    Reset Sandbox
                  </button>
                )}
              </div>

              {rightTab === "terminal" && (
                <TerminalPane
                  sessionSeed={session.seed}
                  quickCmd={quickCmd}
                  fontSize={settings.terminalFontSize}
                  showQuickChips={settings.showQuickChips}
                />
              )}

              {rightTab === "system" && sysOv && (
                <div className="sys-box">
                  <div className="row">
                    <span className="pill pill-green">{sysOv.hostname}</span>
                    <span className="pill">{sysOv.distro}</span>
                    <span className="pill">kernel {sysOv.kernel}</span>
                    <span className="pill pill-cyan">up {sysOv.uptime}</span>
                    <span className={`pill ${sysOv.ufwEnabled ? "pill-green" : "pill-red"}`}>
                      UFW: {sysOv.ufwEnabled ? "active" : "inactive"}
                    </span>
                  </div>

                  <div>
                    <h4 style={{ margin: "0.4rem 0" }}>Users ({sysOv.users.length})</h4>
                    <table className="tbl">
                      <thead><tr><th>User</th><th>UID</th><th>Home</th><th>Shell</th><th>Status</th></tr></thead>
                      <tbody>
                        {sysOv.users.map((u) => (
                          <tr key={u.name}><td>{u.name}</td><td>{u.uid}</td><td>{u.home}</td><td>{u.shell}</td><td>{u.locked ? "locked" : "active"}</td></tr>
                        ))}
                      </tbody>
                    </table>
                  </div>

                  <div>
                    <h4 style={{ margin: "0.4rem 0" }}>Systemd Units ({sysOv.units.length})</h4>
                    <table className="tbl">
                      <thead><tr><th>Unit</th><th>Active</th><th>Enabled</th><th>PID</th></tr></thead>
                      <tbody>
                        {sysOv.units.map((u) => (
                          <tr key={u.name}>
                            <td>{u.name}</td>
                            <td style={{ color: u.active === "active" ? "var(--accent-strong)" : "var(--muted)" }}>{u.active}</td>
                            <td>{u.loadState === "masked" ? "masked" : u.enabled ? "enabled" : "disabled"}</td>
                            <td>{u.mainPid || "-"}</td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>

                  <div>
                    <h4 style={{ margin: "0.4rem 0" }}>UFW Firewall Rules ({sysOv.ufwRules.length})</h4>
                    <table className="tbl">
                      <thead><tr><th>To</th><th>Action</th><th>From</th></tr></thead>
                      <tbody>
                        {sysOv.ufwRules.map((r, i) => (
                          <tr key={i}><td>{r.to}</td><td>{r.action}</td><td>{r.from}</td></tr>
                        ))}
                      </tbody>
                    </table>
                  </div>

                  <div>
                    <h4 style={{ margin: "0.4rem 0" }}>Storage, LVM &amp; Mounts</h4>
                    <table className="tbl">
                      <thead><tr><th>Source</th><th>Target</th><th>FS</th><th>Size</th></tr></thead>
                      <tbody>
                        {sysOv.mounts.map((m) => (
                          <tr key={m.target}><td>{m.source}</td><td>{m.target}</td><td>{m.fsType}</td><td>{m.sizeGb}G</td></tr>
                        ))}
                      </tbody>
                    </table>
                  </div>

                  <div>
                    <h4 style={{ margin: "0.4rem 0" }}>Containers ({sysOv.containers.length})</h4>
                    <table className="tbl">
                      <thead><tr><th>Name</th><th>Image</th><th>Status</th><th>Ports</th></tr></thead>
                      <tbody>
                        {sysOv.containers.length === 0 ? (
                          <tr><td colSpan={4} style={{ color: "var(--muted)" }}>No containers running.</td></tr>
                        ) : sysOv.containers.map((c) => (
                          <tr key={c.name}>
                            <td><code>{c.name}</code></td>
                            <td>{c.image}</td>
                            <td style={{ color: c.running ? "#34d399" : "#f87171" }}>{c.status}</td>
                            <td><code>{c.ports || "-"}</code></td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>

                  <div>
                    <h4 style={{ margin: "0.4rem 0" }}>Staged Lab Files ({labFiles.length})</h4>
                    {labFiles.length === 0 ? (
                      <div style={{ color: "var(--muted)", fontSize: "0.82rem" }}>No staged files under /opt or /etc yet.</div>
                    ) : (
                      <table className="tbl">
                        <thead><tr><th>Path</th><th>Mode</th><th>Lines</th><th>Action</th></tr></thead>
                        <tbody>
                          {labFiles.slice(0, 40).map((f) => (
                            <tr key={f.path}>
                              <td><code>{f.path}</code></td>
                              <td>{f.mode}</td>
                              <td>{f.lines}</td>
                              <td><button className="btn btn-sm btn-ghost" onClick={() => openFilePreview(f.path)}>View</button></td>
                            </tr>
                          ))}
                        </tbody>
                      </table>
                    )}
                  </div>

                  <div>
                    <div className="row" style={{ margin: "0.4rem 0" }}>
                      <h4 style={{ margin: 0 }}>Command Audit Log ({auditLog.length})</h4>
                      <div className="spacer" />
                      {auditLog.length > 0 && (
                        <button className="btn btn-sm btn-ghost" onClick={() => api.clearAudit().then(() => setAuditLog([]))}>Clear</button>
                      )}
                    </div>
                    {auditLog.length === 0 ? (
                      <div style={{ color: "var(--muted)", fontSize: "0.82rem" }}>Run commands in the terminal to inspect your live audit trail.</div>
                    ) : (
                      <table className="tbl">
                        <thead><tr><th>Time</th><th>Cwd</th><th>Command</th><th>Exit</th></tr></thead>
                        <tbody>
                          {auditLog.slice().reverse().slice(0, 25).map((e, i) => (
                            <tr key={i}>
                              <td>{e.time}</td>
                              <td><code>{e.cwd}</code></td>
                              <td><code>{e.command}</code></td>
                              <td style={{ color: e.exitCode === 0 ? "var(--accent-strong)" : "#f87171" }}>{e.exitCode}</td>
                            </tr>
                          ))}
                        </tbody>
                      </table>
                    )}
                  </div>
                </div>
              )}

              {rightTab === "ref" && (
                <div className="sys-box">
                  <input className="input" placeholder="Search commands (useradd, chmod, lvm, ufw, nginx...)" value={refQuery} onChange={(e) => setRefQuery(e.target.value)} />
                  <table className="tbl">
                    <thead><tr><th>Category</th><th>Command</th><th>Purpose</th></tr></thead>
                    <tbody>
                      {filteredRefs.map((r, i) => (
                        <tr key={i}>
                          <td><span className="pill">{r.category}</span></td>
                          <td><code>{r.cmd}</code></td>
                          <td style={{ fontFamily: "var(--font)", color: "var(--text-2)" }}>{r.desc}</td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              )}
            </section>
          </div>
        ) : (
          // MCQ RUNNER
          <div className="page" style={{ maxWidth: 820 }}>
            <div className="q-strip" style={{ borderRadius: 10, border: "1px solid var(--border)", marginBottom: "1rem" }}>
              {session.questions?.map((q, i) => (
                <button
                  key={q.id}
                  className={`q-btn ${i === activeQ ? "active" : session.answers?.[q.id]?.length ? "ok" : ""}`}
                  onClick={() => setActiveQ(i)}
                >
                  {i + 1}
                </button>
              ))}
              <div className="spacer" />
              {currentMeta && (
                <button
                  className={`btn btn-sm ${flagged.has(currentMeta.id) ? "btn-warn" : ""}`}
                  onClick={() =>
                    setFlagged((p) => {
                      const n = new Set(p);
                      n.has(currentMeta.id) ? n.delete(currentMeta.id) : n.add(currentMeta.id);
                      return n;
                    })
                  }
                >
                  {flagged.has(currentMeta.id) ? "★" : "☆"}
                </button>
              )}
              {currentMeta && (
                <button className="btn btn-sm" title="Report a bug or issue with this question on GitHub" onClick={() => setReportOpen(true)}>
                  ⚑ Report Issue
                </button>
              )}
            </div>
            {qDetail && (
              <div className="card">
                <span className="pill pill-cyan">{qDetail.domain}</span>
                <Markdown content={qDetail.markdown} />
                <div style={{ display: "flex", flexDirection: "column", gap: "0.55rem" }}>
                  {qDetail.options?.map((opt, idx) => {
                    const sel = (session.answers?.[qDetail.id] || []).includes(idx);
                    return (
                      <button key={idx} className={`mcq-opt ${sel ? "sel" : ""}`} onClick={() => toggleOption(idx)}>
                        <span className="pill">{String.fromCharCode(65 + idx)}</span>
                        <span>{opt}</span>
                      </button>
                    );
                  })}
                </div>
                <div className="row" style={{ marginTop: "0.75rem" }}>
                  <button className="btn" disabled={activeQ === 0} onClick={() => setActiveQ((x) => x - 1)}>← Previous</button>
                  <div className="spacer" />
                  <button className="btn btn-primary" disabled={activeQ >= (session.questions?.length || 1) - 1} onClick={() => setActiveQ((x) => x + 1)}>Next →</button>
                </div>
              </div>
            )}
          </div>
        )}

        {tipsOpen && (
          <div className="modal-bg" onClick={() => setTipsOpen(false)}>
            <div className="modal" onClick={(e) => e.stopPropagation()}>
              <div className="row" style={{ marginBottom: "0.5rem" }}>
                <strong>Track Cheat Sheet</strong>
                <div className="spacer" />
                <button className="btn btn-sm" onClick={() => setTipsOpen(false)}>Close</button>
              </div>
              <Markdown content={tipsMd} />
            </div>
          </div>
        )}

        {renderGlobalModals()}
      </div>
    );
  }

  // ==================== RESULTS SCREEN ====================
  if (session.state === "ended" && results) {
    return (
      <div className="shell">
        <header className="topbar">
          <div className="row"><span className="brand-badge">$_</span><strong>linux-forge Results</strong></div>
          <div className="row">
            <button
              className="btn btn-sm"
              onClick={() => {
                const lines = [
                  `# Post-Incident Review — ${results.certification} (${results.bankId})`,
                  `- **Mode:** \`${results.mode}\` | **Seed:** \`${results.seed}\` | **Score:** **${results.percent}%** (${results.earned}/${results.total} pts)`,
                  `- **Status:** ${results.passed ? "PASSED" : "FAILED"} (threshold: ${results.passingScore}%)`,
                  `- **Elapsed:** ${fmtClock(results.elapsedSeconds)}`,
                  "",
                  "## Tasks & Remediation",
                  ...results.questions.flatMap((q) => [
                    `### ${q.id} — ${q.title} (${q.verdict.toUpperCase()} ${q.earned}/${q.total} pts)`,
                    ...(q.checks || []).map((c) => `- ${c.passed ? "✓" : "✗"} ${c.desc}: ${c.message}`),
                    "",
                  ]),
                ];
                const blob = new Blob([lines.join("\n")], { type: "text/markdown" });
                const a = document.createElement("a");
                a.href = URL.createObjectURL(blob);
                a.download = `linux-forge-pir-${results.bankId}-${results.seed}.md`;
                a.click();
                URL.revokeObjectURL(a.href);
                setToast("Downloaded Post-Incident Review (.md)");
              }}
            >
              Export PIR (.md)
            </button>
            {(() => {
              const failedIds = results.questions.filter((q) => q.verdict !== "correct").map((q) => q.id);
              return failedIds.length > 0 ? (
                <button
                  className="btn btn-sm btn-primary"
                  onClick={async () => {
                    try {
                      await api.reset();
                      await api.start(results.bankId, results.mode || "training", "", [], false, {
                        questionIds: failedIds,
                        retryOfSeed: results.seed,
                      });
                      setActiveQ(0);
                      setResults(null);
                      await refresh();
                      setToast(`Retrying ${failedIds.length} failed task(s) with fresh names`);
                    } catch (e) {
                      setError((e as Error).message);
                    }
                  }}
                >
                  Retry Failed ({failedIds.length}) · Fresh Names
                </button>
              ) : null;
            })()}
            <button className="btn btn-sm" onClick={() => downloadMarkdownReport(results)}>Export .md Report</button>
            <button className="btn btn-sm btn-primary" onClick={backToLobby}>Back to Tracks</button>
          </div>
        </header>
        <div className="page">
          <div className="hero">
            <div>
              <span className={`pill ${results.passed ? "pill-green" : "pill-red"}`}>
                {results.passed ? "PASSED" : "NEEDS PRACTICE"}
              </span>
              <h1 style={{ marginTop: "0.4rem" }}>{results.percent}% — {results.certification}</h1>
              <p>Mode: <strong>{results.mode}</strong> · Seed: <code>{results.seed}</code> · Points: {results.earned}/{results.total} · Threshold: {results.passingScore}%</p>
            </div>
            <div className="kpi-strip">
              <div className="kpi"><div className="kpi-val">{results.questions.filter((q) => q.verdict === "correct").length}/{results.questions.length}</div><div className="kpi-lbl">Passed</div></div>
            </div>
          </div>

          <h3>Domain Breakdown</h3>
          <div className="grid-cards" style={{ marginBottom: "1.5rem" }}>
            {results.domains.map((d) => {
              const p = d.total ? Math.round((d.earned * 100) / d.total) : 0;
              return (
                <div key={d.domain} className="card">
                  <div className="row"><strong>{d.domain}</strong><div className="spacer" /><span className="pill">{p}%</span></div>
                  <div className="bar"><div className="bar-fill" style={{ width: `${p}%` }} /></div>
                  <small style={{ color: "var(--muted)" }}>{d.earned}/{d.total} pts · {Math.round(d.weightPct)}% weight</small>
                </div>
              );
            })}
          </div>

          <h3>Task Review</h3>
          <div style={{ display: "flex", flexDirection: "column", gap: "0.75rem" }}>
            {results.questions.map((q) => (
              <div key={q.id} className="card">
                <div className="row">
                  <span className={`pill ${q.verdict === "correct" ? "pill-green" : "pill-red"}`}>{q.verdict}</span>
                  <strong>{q.id}: {q.title}</strong>
                  <div className="spacer" />
                  <span className="pill">{q.earned}/{q.total} pts</span>
                </div>
                {q.checks?.map((c) => (
                  <div key={c.id} className={`check-line ${c.passed ? "pass" : "fail"}`}>
                    <span>{c.passed ? "✓" : "✗"}</span><span>{c.desc}: {c.message}</span>
                  </div>
                ))}
                {q.solution && <details><summary style={{ cursor: "pointer", fontSize: "0.84rem", color: "var(--accent-strong)" }}>Show Solution</summary><Markdown content={q.solution} /></details>}
              </div>
            ))}
          </div>
        </div>
        {renderGlobalModals()}
      </div>
    );
  }

  // ==================== LOBBY / MODE / REFERENCE / PROGRESS ====================
  return (
    <div className="shell">
      <header className="topbar">
        <div className="row">
          <button className="brand" onClick={() => setScreen("tracks")}>
            <span className="brand-badge">$_</span>
            <span>linux-forge</span>
          </button>
          <button className={`nav-tab ${screen === "tracks" || screen === "mode" ? "active" : ""}`} onClick={() => setScreen("tracks")}>Tracks ({info?.totalTracks || 30})</button>
          <button className={`nav-tab ${screen === "roadmaps" ? "active" : ""}`} onClick={() => setScreen("roadmaps")}>Roadmaps</button>
          <button className={`nav-tab ${screen === "guides" ? "active" : ""}`} onClick={() => setScreen("guides")}>Study Guides</button>
          <button className={`nav-tab ${screen === "reference" ? "active" : ""}`} onClick={() => setScreen("reference")}>Quick Ref</button>
          <button className={`nav-tab ${screen === "progress" ? "active" : ""}`} onClick={() => setScreen("progress")}>Progress</button>
        </div>
        <div className="row">
          <button className="btn btn-sm btn-ghost" onClick={() => { setPaletteOpen(true); setPaletteQuery(""); }} title="Command Palette (Cmd/Ctrl+K)">⌘K Jump</button>
          <span className="pill pill-green" title={`Active profile: ${info?.profile || "sandbox"} | Container: ${info?.containerActive ? `${info.containerEngine} (linux-forge-lab-node)` : "inactive"} | Detected runtimes: ${(info?.runtimes || []).join(", ") || "none"} | Uptime: ${info?.uptimeSec || 0}s`}>
            <span className="pulse-dot" />{" "}
            {info?.profile === "wasm"
              ? "Browser WASM"
              : info?.containerActive
                ? `Real Linux (${info.containerEngine || "docker"})`
                : `${info?.profile || "sandbox"}: ready${info?.runtimes?.length ? ` (+${info.runtimes.join("/")})` : ""}`}
          </span>
          <button className="btn btn-sm btn-ghost" onClick={() => setSettingsOpen(true)} title="Customize Settings">⚙ Settings</button>
          <button className="btn btn-sm btn-ghost" onClick={() => setTheme((t) => (t === "dark" ? "light" : "dark"))}>
            {theme === "dark" ? "☀ Light" : "☾ Dark"}
          </button>
        </div>
      </header>

      <div className="page">
        {error && <div className="callout callout-err" style={{ marginBottom: "1rem" }}>{error}</div>}

        {screen === "tracks" && (
          <>
            <div className="hero">
              <div>
                <span className="pill pill-green">ALL-IN-ONE LINUX ADMINISTRATOR SIMULATOR</span>
                <h1 style={{ marginTop: "0.5rem" }}>All-in-One Linux, Middleware, DevOps &amp; Cloud Lab</h1>
                <p>Built from scratch with an isolated root Linux sandbox (zero Docker needed): <strong>Root Admin, Apache, Nginx, Tomcat, HAProxy, App Servers, Troubleshooting, Databases, Ansible, Terraform, AWS/GCP/Azure, Docker, K8s, GitOps &amp; Observability</strong>.</p>
              </div>
              <div className="kpi-strip">
                <div className="kpi"><div className="kpi-val">{info?.totalTasks || 7242}</div><div className="kpi-lbl">Unique Labs</div></div>
                <div className="kpi"><div className="kpi-val">{info?.totalTracks || 30}</div><div className="kpi-lbl">Tracks</div></div>
                <div className="kpi"><div className="kpi-val">{analytics?.totalAttempts || 0}</div><div className="kpi-lbl">Runs</div></div>
              </div>
            </div>

            <UpgradesPanel
              totalTasks={info?.totalTasks || 7242}
              onToast={setToast}
              onStartTrack={(bankId, questionIds) => {
                if (questionIds && questionIds.length > 0) {
                  api
                    .start(bankId, "training", "", [], false, { questionIds })
                    .then(() => refresh())
                    .catch((e) => setError((e as Error).message));
                  return;
                }
                setSelectedBankId(bankId);
                setPickedDomains([]);
                setSeed("");
                setScreen("mode");
              }}
            />

            {recs.length > 0 && (
              <div className="card" style={{ marginBottom: "0.9rem", padding: "0.75rem 1rem" }}>
                <div className="row" style={{ flexWrap: "wrap", gap: "0.5rem" }}>
                  <button className="btn btn-sm" onClick={() => setReportOpen(true)}>⚑ Report Issue</button>
                  <strong style={{ fontSize: "0.86rem" }}>Recommended Next:</strong>
                  {recs.map((rc) => (
                    <button
                      key={rc.bankId}
                      className="chip"
                      title={rc.reason}
                      onClick={() => {
                        setSelectedBankId(rc.bankId);
                        setPickedDomains([]);
                        setSeed("");
                        setScreen("mode");
                      }}
                    >
                      {rc.title}{rc.avgPct > 0 ? ` (${rc.avgPct}%)` : ""}
                    </button>
                  ))}
                </div>
              </div>
            )}

            <div className="row" style={{ marginBottom: "0.65rem" }}>
              {[
                ["all", "All Tracks (30)"],
                ["linux", "Linux & Root"],
                ["middleware", "Apache / Tomcat / MW"],
                ["troubleshooting", "Break/Fix"],
                ["iac", "Ansible / Terraform / CI"],
                ["cloud", "Cloud / K8s / SRE"],
                ["security", "Security & IAM"],
                ["quiz", "MCQs"],
              ].map(([id, label]) => (
                <button key={id} className={`chip ${catFilter === id ? "on" : ""}`} onClick={() => setCatFilter(id)}>
                  {label}
                </button>
              ))}
            </div>
            <div className="row" style={{ marginBottom: "1rem" }}>
              {["all", "beginner", "intermediate", "advanced"].map((lv) => (
                <button key={lv} className={`chip ${levelFilter === lv ? "on" : ""}`} onClick={() => setLevelFilter(lv)}>
                  {lv.toUpperCase()}
                </button>
              ))}
              <button className="btn btn-sm" onClick={() => setScreen("roadmaps")}>Explore Career Roadmaps →</button>
              <div className="spacer" />
              <input className="input" placeholder="Search tracks (apache, tomcat, ansible, terraform, fix...)" value={trackQuery} onChange={(e) => setTrackQuery(e.target.value)} style={{ width: 360 }} />
            </div>

            <div className="grid-cards">
              {filteredBanks.map((b) => {
                const st = bestByBank[b.id];
                const avCls = b.examType === "mcq" ? "avatar mcq" : b.id === "security-hardening" ? "avatar sec" : "avatar";
                return (
                  <div key={b.id} className="card" style={settings.compactCards ? { padding: "0.75rem", gap: "0.45rem" } : undefined}>
                    <div className="row" style={{ alignItems: "flex-start" }}>
                      <div className={avCls}>{b.certification}</div>
                      <div style={{ flex: 1 }}>
                        <h2 className="card-title">{b.title}</h2>
                        <div className="row" style={{ marginTop: "0.25rem" }}>
                          <span className="pill">{b.questionCount} tasks</span>
                          <span className="pill">{b.duration}</span>
                          <span className="pill pill-cyan">{b.level || "all"}</span>
                        </div>
                      </div>
                    </div>
                    <p className="card-desc">{b.description}</p>
                    <div className="row">
                      {Object.entries(b.domainWeights).map(([d, w]) => (
                        <span key={d} className="pill">{d} · {w}%</span>
                      ))}
                    </div>
                    {st && (
                      <div>
                        <div className="row" style={{ fontSize: "0.78rem", marginBottom: "0.25rem" }}>
                          <span>Best: <strong>{st.best}%</strong></span>
                          <span className={`pill ${st.best >= 85 ? "pill-green" : st.best >= b.passingScore ? "pill-cyan" : "pill-red"}`}>
                            {st.best >= 85 ? "Mastered" : st.best >= b.passingScore ? "Passed" : "In Progress"}
                          </span>
                          <div className="spacer" />
                          <span>{st.count} attempt{st.count === 1 ? "" : "s"}</span>
                        </div>
                        <div className="bar"><div className="bar-fill" style={{ width: `${st.best}%` }} /></div>
                      </div>
                    )}
                    <div className="row" style={{ marginTop: "auto" }}>
                      <span style={{ fontFamily: "var(--mono)", fontSize: "0.73rem", color: "var(--muted)" }}>pass {b.passingScore}%</span>
                      <div className="spacer" />
                      <button
                        className="btn btn-primary btn-sm"
                        onClick={() => {
                          setSelectedBankId(b.id);
                          setPickedDomains([]);
                          setSeed("");
                          setScreen("mode");
                        }}
                      >
                        Launch Track →
                      </button>
                    </div>
                  </div>
                );
              })}
            </div>
          </>
        )}

        {screen === "roadmaps" && (
          <>
            <div className="hero">
              <div>
                <span className="pill pill-cyan">STRUCTURED LEARNING PATHS</span>
                <h1 style={{ marginTop: "0.45rem" }}>Role-Based Career Roadmaps</h1>
                <p>Follow guided sequences across Linux Root, Apache/Tomcat/Middleware, Troubleshooting, DevOps/Ansible/Terraform, Cloud/Kubernetes, and Security/SRE. Click any stage to jump right in.</p>
              </div>
            </div>
            <div style={{ display: "flex", flexDirection: "column", gap: "1.25rem" }}>
              {ROADMAPS.map((rm) => (
                <div key={rm.id} className="card">
                  <div className="row">
                    <h2 className="card-title" style={{ fontSize: "1.2rem" }}>{rm.title}</h2>
                    <span className="pill pill-green">{rm.badge}</span>
                  </div>
                  <p className="card-desc">{rm.summary}</p>
                  <div className="grid-cards" style={{ gridTemplateColumns: "repeat(auto-fill, minmax(220px, 1fr))" }}>
                    {rm.steps.map((st, idx) => {
                      const bank = banks.find((b) => b.id === st.trackId);
                      const stat = bestByBank[st.trackId];
                      return (
                        <button
                          key={st.trackId}
                          type="button"
                          className="card"
                          style={{ textAlign: "left", cursor: "pointer", background: "var(--surface-2)", boxShadow: "none", padding: "0.9rem" }}
                          onClick={() => {
                            if (bank) {
                              setSelectedBankId(bank.id);
                              setPickedDomains([]);
                              setSeed("");
                              setScreen("mode");
                            }
                          }}
                        >
                          <div className="row">
                            <span className="pill pill-cyan">Step {idx + 1}</span>
                            {stat && <span className={`pill ${stat.passed ? "pill-green" : "pill-amber"}`}>Best {stat.best}%</span>}
                          </div>
                          <strong style={{ fontSize: "0.92rem", color: "var(--text)" }}>{bank?.title || st.trackId}</strong>
                          <span style={{ fontSize: "0.78rem", color: "var(--muted)" }}>{st.note}</span>
                          {bank && <span style={{ fontFamily: "var(--mono)", fontSize: "0.72rem", color: "var(--accent-strong)" }}>{bank.questionCount} labs →</span>}
                        </button>
                      );
                    })}
                  </div>
                </div>
              ))}
            </div>
          </>
        )}

        {screen === "mode" && selectedBank && (
          <>
            <button className="btn btn-sm btn-ghost" onClick={() => setScreen("tracks")} style={{ marginBottom: "0.75rem" }}>← All Tracks</button>
            <h1 style={{ margin: "0 0 0.35rem" }}>{selectedBank.title}</h1>
            <p className="card-desc" style={{ marginBottom: "1.25rem" }}>{selectedBank.description}</p>

            <div className="mode-grid">
              <div className="mode-card rec">
                <div className="row"><strong>Training Mode</strong><span className="pill pill-green">Recommended</span></div>
                <div className="mode-time">Untimed</div>
                <p className="card-desc">Hints, reference solutions, Check Task, Check All, and Reset Task unlocked.</p>
                <button className="btn btn-primary" disabled={starting} onClick={() => startSession("training")}>
                  {starting ? "Starting..." : "Start Training"}
                </button>
              </div>
              <div className="mode-card">
                <strong>Mastery Mode</strong>
                <div className="mode-time">{Math.round(selectedBank.masterySec / 60)} min</div>
                <p className="card-desc">Half-time speed drill with hints/solutions locked for muscle memory.</p>
                <button className="btn" disabled={starting} onClick={() => startSession("mastery")}>Start Mastery</button>
              </div>
              <div className="mode-card">
                <strong>Exam Simulation</strong>
                <div className="mode-time">{Math.round(selectedBank.durationSec / 60)} min</div>
                <p className="card-desc">Full realistic exam clock, 5-min warning, auto-grade on submit.</p>
                <button className="btn" disabled={starting} onClick={() => startSession("exam")}>Start Exam</button>
              </div>
            </div>

            <div className="card" style={{ marginTop: "1.25rem" }}>
              <strong>Customize Draw (Optional)</strong>
              <div className="row">
                {Object.keys(selectedBank.domainWeights).map((d) => {
                  const on = pickedDomains.includes(d);
                  return (
                    <button key={d} className={`chip ${on ? "on" : ""}`} onClick={() => setPickedDomains((p) => (on ? p.filter((x) => x !== d) : [...p, d]))}>
                      {d}
                    </button>
                  );
                })}
              </div>
              <div className="row">
                <label style={{ fontSize: "0.84rem" }}>Seed: <input className="input" placeholder="auto (6 hex)" value={seed} onChange={(e) => setSeed(e.target.value)} style={{ width: 150 }} /></label>
                <label style={{ fontSize: "0.84rem", display: "flex", alignItems: "center", gap: "0.35rem" }}>
                  <input type="checkbox" checked={adaptive} onChange={(e) => setAdaptive(e.target.checked)} /> Adaptive weak-domain boost
                </label>
              </div>
            </div>
          </>
        )}

        {screen === "guides" && (
          <>
            <div className="hero">
              <div>
                <span className="pill pill-green">BUILT-IN REFERENCE LIBRARY</span>
                <h1 style={{ marginTop: "0.45rem" }}>Study Guides &amp; Production Handbooks</h1>
                <p>Deep-dive notes covering Linux Root/Sudo, Permissions/ACLs, Systemd, Apache, Tomcat/JVM, Nginx/HAProxy, LVM/ZFS, Networking/VPN, CIS Security, Ansible, Terraform, Kubernetes, GitOps &amp; SRE — with one-click copyable commands.</p>
              </div>
              <input className="input" placeholder="Search guides..." value={guideQuery} onChange={(e) => setGuideQuery(e.target.value)} style={{ width: 260 }} />
            </div>
            <div className="guide-layout">
              <div style={{ display: "flex", flexDirection: "column", gap: "0.5rem" }}>
                {filteredGuides.map((g) => (
                  <button key={g.id} className={`guide-item ${activeGuide?.id === g.id ? "active" : ""}`} onClick={() => setActiveGuideId(g.id)}>
                    <div className="row">
                      <span className="pill pill-cyan">{g.category}</span>
                      <span style={{ fontSize: "0.7rem", color: "var(--muted)" }}>{g.readTime}</span>
                    </div>
                    <strong style={{ fontSize: "0.9rem" }}>{g.title}</strong>
                    <span style={{ fontSize: "0.77rem", color: "var(--muted)" }}>{g.summary}</span>
                  </button>
                ))}
              </div>
              {activeGuide && (
                <div className="card" style={{ padding: "1.5rem" }}>
                  <div className="row">
                    <span className="pill pill-green">{activeGuide.category}</span>
                    <span className="pill">{activeGuide.level}</span>
                    <span className="pill pill-cyan">{activeGuide.readTime} read</span>
                  </div>
                  <h2 style={{ margin: "0.25rem 0 0", fontSize: "1.45rem" }}>{activeGuide.title}</h2>
                  <p className="card-desc">{activeGuide.summary}</p>
                  <Markdown content={activeGuide.markdown} />
                </div>
              )}
            </div>
          </>
        )}

        {screen === "reference" && (
          <>
            <div className="row" style={{ marginBottom: "0.75rem" }}>
              <h1 style={{ margin: 0 }}>Linux &amp; DevOps Quick Reference</h1>
              <div className="spacer" />
              <input className="input" placeholder="Filter commands..." value={refQuery} onChange={(e) => setRefQuery(e.target.value)} style={{ width: 280 }} />
            </div>
            <div className="row" style={{ marginBottom: "1rem" }}>
              {refCategories.map((c) => (
                <button key={c} className={`chip ${refCat === c ? "on" : ""}`} onClick={() => setRefCat(c)}>
                  {c === "all" ? `All (${refs.length})` : c}
                </button>
              ))}
            </div>
            <div className="card">
              <table className="tbl">
                <thead><tr><th>Category</th><th>Command</th><th>Description</th></tr></thead>
                <tbody>
                  {filteredRefs.map((r, i) => (
                    <tr key={i}>
                      <td><span className="pill">{r.category}</span></td>
                      <td>
                        <code>{r.cmd}</code>{" "}
                        <button className="pill copy-pill" style={{ marginLeft: "0.35rem" }} onClick={() => copyCmd(r.cmd)}>
                          {copiedCmd === r.cmd ? "✓ Copied" : "Copy"}
                        </button>
                      </td>
                      <td style={{ fontFamily: "var(--font)", color: "var(--text-2)" }}>{r.desc}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </>
        )}

        {screen === "progress" && (
          <>
            <div className="row" style={{ marginBottom: "1rem" }}>
              <h1 style={{ margin: 0 }}>Progress &amp; Readiness</h1>
              <div className="spacer" />
              <a className="btn btn-sm" href="/api/history/export">Export JSON</a>
              <button className="btn btn-sm" onClick={() => fileRef.current?.click()}>Import JSON</button>
              <button className="btn btn-sm btn-danger" onClick={async () => { await api.clearHistory(); refresh(); }}>Clear History</button>
              <input ref={fileRef} type="file" accept=".json" hidden onChange={async (e) => {
                const f = e.target.files?.[0];
                if (!f) return;
                const data = JSON.parse(await f.text());
                await api.importHistory(data);
                refresh();
              }} />
            </div>
            <div className="grid-cards" style={{ marginBottom: "1.25rem" }}>
              <div className="card"><div className="kpi-lbl">Attempts</div><div className="kpi-val">{analytics?.totalAttempts || 0}</div></div>
              <div className="card"><div className="kpi-lbl">Pass Rate</div><div className="kpi-val">{analytics?.passRate || 0}%</div></div>
              <div className="card"><div className="kpi-lbl">Best Score</div><div className="kpi-val">{analytics?.bestScore || 0}%</div></div>
              <div className="card"><div className="kpi-lbl">Streak</div><div className="kpi-val">{analytics?.currentStreak || 0}</div></div>
            </div>
            {(analytics?.recentTrend?.length || 0) > 1 && (() => {
              const pts = analytics!.recentTrend!;
              const w = 640, h = 130, pad = 16;
              const coords = pts.map((v, i) => {
                const x = pad + (i / Math.max(1, pts.length - 1)) * (w - pad * 2);
                const y = h - pad - (v / 100) * (h - pad * 2);
                return `${x.toFixed(1)},${y.toFixed(1)}`;
              });
              const area = `${pad},${h - pad} ${coords.join(" ")} ${w - pad},${h - pad}`;
              return (
                <div className="card" style={{ marginBottom: "1.25rem" }}>
                  <div className="row"><strong>Score Trend (Last {pts.length} Runs)</strong><span className="pill pill-green">70% target line</span></div>
                  <svg viewBox={`0 0 ${w} ${h}`} className="trend-box">
                    <line x1={pad} y1={h - pad - 0.7 * (h - pad * 2)} x2={w - pad} y2={h - pad - 0.7 * (h - pad * 2)} stroke="rgba(245,158,11,0.45)" strokeDasharray="5 5" />
                    <polygon points={area} fill="rgba(16,185,129,0.16)" />
                    <polyline points={coords.join(" ")} fill="none" stroke="#10b981" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
                    {pts.map((v, i) => {
                      const x = pad + (i / Math.max(1, pts.length - 1)) * (w - pad * 2);
                      const y = h - pad - (v / 100) * (h - pad * 2);
                      return <circle key={i} cx={x} cy={y} r="4.5" fill="#34d399" />;
                    })}
                  </svg>
                </div>
              );
            })()}
            {bookmarks.length > 0 && (
              <div className="card" style={{ marginBottom: "1.25rem" }}>
                <strong>Saved Bookmarks ({bookmarks.length})</strong>
                <div className="row">
                  {bookmarks.map((bm) => (
                    <button key={bm.key} className="chip" onClick={() => { setSelectedBankId(bm.bankId); setScreen("mode"); }}>
                      🔖 {bm.bankId}/{bm.qid}: {bm.title}
                    </button>
                  ))}
                </div>
              </div>
            )}
            <div className="card">
              <div className="row" style={{ marginBottom: "0.35rem" }}>
                <strong>Attempt History</strong>
                <span className="pill">Training · Mastery · Exam recorded locally</span>
              </div>
              {history.length === 0 ? (
                <p className="card-desc">No completed runs yet. Training, Mastery, and Exam attempts are all recorded locally!</p>
              ) : (
                <table className="tbl">
                  <thead><tr><th>Track</th><th>Mode</th><th>Seed</th><th>Score</th><th>Result</th><th>Action</th></tr></thead>
                  <tbody>
                    {history.map((a) => (
                      <tr key={a.id}>
                        <td>{a.bankId}</td>
                        <td>{a.mode}</td>
                        <td>{a.seed}</td>
                        <td>{a.percent}%</td>
                        <td><span className={`pill ${a.passed ? "pill-green" : "pill-red"}`}>{a.passed ? "PASS" : "FAIL"}</span></td>
                        <td>
                          {a.failedIds && a.failedIds.length > 0 ? (
                            <button
                              className="btn btn-sm btn-ghost"
                              onClick={async () => {
                                try {
                                  await api.reset();
                                  await api.start(a.bankId, a.mode || "training", "", [], false, {
                                    questionIds: a.failedIds,
                                    retryOfSeed: a.seed,
                                  });
                                  setActiveQ(0);
                                  await refresh();
                                } catch (e) {
                                  setError((e as Error).message);
                                }
                              }}
                            >
                              Retry ({a.failedIds.length})
                            </button>
                          ) : (
                            <span style={{ color: "var(--muted)", fontSize: "0.78rem" }}>—</span>
                          )}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              )}
            </div>
          </>
        )}
      </div>

      {renderGlobalModals()}
      {helpOpen && (
        <div className="modal-bg" onClick={() => setHelpOpen(false)}>
          <div className="modal" onClick={(e) => e.stopPropagation()}>
            <div className="row" style={{ marginBottom: "0.6rem" }}>
              <strong>Keyboard Shortcuts</strong>
              <div className="spacer" />
              <button className="btn btn-sm" onClick={() => setHelpOpen(false)}>Close</button>
            </div>
            <table className="tbl">
              <tbody>
                <tr><td><span className="pill">Cmd/Ctrl + K</span></td><td>Open Command Palette (jump to any of 30 tracks)</td></tr>
                <tr><td><span className="pill">[</span> / <span className="pill">]</span></td><td>Previous / Next lab task</td></tr>
                <tr><td><span className="pill">f</span></td><td>Flag current task for review</td></tr>
                <tr><td><span className="pill">t</span></td><td>Toggle track Cheat Sheet</td></tr>
                <tr><td><span className="pill">?</span></td><td>Toggle Keyboard Shortcuts</td></tr>
                <tr><td><span className="pill">Esc</span></td><td>Close active modal</td></tr>
              </tbody>
            </table>
          </div>
        </div>
      )}
    </div>
  );
}
