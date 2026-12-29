import { useEffect, useState } from "react";
import { api, type RoadmapSummary, type SRSItem, type TopologyState } from "../api";

interface Props {
  onStartTrack: (bankId: string, questionIds?: string[]) => void;
  onToast: (msg: string) => void;
  totalTasks: number;
}

export function UpgradesPanel({ onStartTrack, onToast, totalTasks }: Props) {
  const [srs, setSrs] = useState<SRSItem[]>([]);
  const [roadmaps, setRoadmaps] = useState<RoadmapSummary[]>([]);
  const [topo, setTopo] = useState<TopologyState | null>(null);
  const [chaosNote, setChaosNote] = useState("");
  const [openTab, setOpenTab] = useState<"srs" | "roadmaps" | "topo">("roadmaps");

  const refreshTopo = () => {
    api.topology().then(setTopo).catch(() => {});
  };

  useEffect(() => {
    api.srsDue().then((r) => setSrs(r.items || [])).catch(() => {});
    api.roadmaps().then((r) => setRoadmaps(r.roadmaps || [])).catch(() => {});
    refreshTopo();
  }, []);

  const injectChaos = async (scenario: string) => {
    try {
      const res = await api.chaosInject(scenario);
      setChaosNote(`Injected: ${res.title} — ${res.hint}`);
      onToast(`Chaos injected: ${res.title}`);
      refreshTopo();
    } catch (e) {
      onToast((e as Error).message);
    }
  };

  const healChaos = async () => {
    try {
      await api.chaosHeal();
      setChaosNote("All services restored to healthy state.");
      onToast("Topology healed");
      refreshTopo();
    } catch (e) {
      onToast((e as Error).message);
    }
  };

  const downloadCertificate = () => {
    const completed = roadmaps.reduce((s, r) => s + r.done, 0);
    const total = roadmaps.reduce((s, r) => s + r.total, 0);
    const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="960" height="540" viewBox="0 0 960 540">
  <rect width="960" height="540" rx="18" fill="#0b111a" stroke="#10b981" stroke-width="4"/>
  <text x="480" y="105" text-anchor="middle" fill="#10b981" font-family="ui-monospace, monospace" font-size="22">LINUX-FORGE · PROGRESS CERTIFICATE</text>
  <text x="480" y="190" text-anchor="middle" fill="#f8fafc" font-family="system-ui, sans-serif" font-size="42" font-weight="700">Linux &amp; DevOps Lab Mastery</text>
  <text x="480" y="255" text-anchor="middle" fill="#cbd5e1" font-family="system-ui, sans-serif" font-size="22">${completed} / ${total} Tracks Passed · ${totalTasks.toLocaleString()} Unique Practical Labs</text>
  <text x="480" y="340" text-anchor="middle" fill="#94a3b8" font-family="ui-monospace, monospace" font-size="16">Issued ${new Date().toISOString().slice(0, 10)} · Independent Hands-On Simulator</text>
  <rect x="330" y="395" width="300" height="44" rx="22" fill="#064e3b" stroke="#10b981"/>
  <text x="480" y="423" text-anchor="middle" fill="#34d399" font-family="ui-monospace, monospace" font-size="16">https://github.com/WhoisMonesh/linux-forge</text>
</svg>`;
    const blob = new Blob([svg], { type: "image/svg+xml" });
    const a = document.createElement("a");
    a.href = URL.createObjectURL(blob);
    a.download = "linux-forge-certificate.svg";
    a.click();
    URL.revokeObjectURL(a.href);
    onToast("Downloaded linux-forge-certificate.svg");
  };

  const dueCount = srs.filter((x) => x.due).length;

  return (
    <section className="card" style={{ marginBottom: "1rem" }}>
      <div className="row" style={{ marginBottom: "0.75rem", flexWrap: "wrap", gap: "0.4rem" }}>
        <strong>Skill Trees · Spaced Repetition · Live Topology</strong>
        <div className="spacer" />
        <button className={`btn btn-sm ${openTab === "roadmaps" ? "btn-primary" : ""}`} onClick={() => setOpenTab("roadmaps")}>
          Roadmaps ({roadmaps.length})
        </button>
        <button className={`btn btn-sm ${openTab === "srs" ? "btn-primary" : ""}`} onClick={() => setOpenTab("srs")}>
          Review Due ({dueCount})
        </button>
        <button className={`btn btn-sm ${openTab === "topo" ? "btn-primary" : ""}`} onClick={() => { setOpenTab("topo"); refreshTopo(); }}>
          Topology &amp; Chaos
        </button>
        <button className="btn btn-sm" onClick={downloadCertificate}>Certificate SVG</button>
      </div>

      {openTab === "roadmaps" && (
        <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(260px, 1fr))", gap: "0.7rem" }}>
          {roadmaps.map((rm) => (
            <div key={rm.id} style={{ background: "var(--surface-2, rgba(15,23,42,0.5))", border: "1px solid var(--border, rgba(148,163,184,0.2))", borderRadius: 10, padding: "0.75rem" }}>
              <div className="row" style={{ justifyContent: "space-between", marginBottom: "0.25rem" }}>
                <strong style={{ fontSize: 13.5 }}>{rm.title}</strong>
                <span className="pill">{rm.pct}%</span>
              </div>
              <small style={{ color: "var(--muted)" }}>{rm.level} · ~{rm.hours}h · {rm.labs} labs · {rm.done}/{rm.total} passed</small>
              <div style={{ height: 6, background: "rgba(148,163,184,0.2)", borderRadius: 999, overflow: "hidden", margin: "0.45rem 0" }}>
                <div style={{ width: `${rm.pct}%`, height: "100%", background: "#10b981" }} />
              </div>
              <div style={{ display: "flex", flexWrap: "wrap", gap: 4 }}>
                {rm.tracks.map((t) => (
                  <button key={t.id} className="btn btn-sm" style={{ fontSize: 10.5, padding: "2px 6px" }} onClick={() => onStartTrack(t.id)}>
                    {t.passed ? "✓ " : ""}{t.id}
                  </button>
                ))}
              </div>
            </div>
          ))}
        </div>
      )}

      {openTab === "srs" && (
        <div>
          {srs.length === 0 ? (
            <p style={{ color: "var(--muted)", margin: 0 }}>No missed tasks scheduled yet — complete a Training, Mastery, or Exam session to populate your spaced-repetition queue (1d → 3d → 7d → 14d → 30d).</p>
          ) : (
            <div style={{ display: "grid", gap: "0.4rem" }}>
              {srs.slice(0, 12).map((it) => (
                <div key={`${it.bankId}/${it.questionId}`} className="row" style={{ justifyContent: "space-between", padding: "0.45rem 0.6rem", border: "1px solid rgba(148,163,184,0.18)", borderRadius: 8 }}>
                  <div>
                    <strong>{it.title}</strong> <span className="pill">{it.bankId}/{it.questionId}</span>
                    <div style={{ fontSize: 12, color: "var(--muted)" }}>{it.reason} · interval {it.intervalDays}d</div>
                  </div>
                  <button className="btn btn-sm btn-primary" onClick={() => onStartTrack(it.bankId, [it.questionId])}>
                    Retry Fresh
                  </button>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {openTab === "topo" && topo && (
        <div>
          <svg viewBox="0 0 760 190" style={{ width: "100%", maxHeight: 200, background: "#070b10", borderRadius: 10, border: "1px solid rgba(148,163,184,0.2)" }}>
            {[
              { x: 110, y: 95, n: topo.nodes[0] },
              { x: 300, y: 95, n: topo.nodes[1] },
              { x: 490, y: 95, n: topo.nodes[2] },
              { x: 300, y: 28, n: topo.nodes[3] },
              { x: 660, y: 95, n: topo.nodes[4] },
            ].map((p, i, arr) => {
              const lines = [
                [0, 1],
                [1, 2],
                [3, 0],
                [3, 1],
                [3, 4],
              ];
              return i === 0 ? lines.map(([a, b], li) => (
                <line key={li} x1={arr[a].x} y1={arr[a].y} x2={arr[b].x} y2={arr[b].y} stroke={topo.edges[li]?.ok ? "#10b981" : "#f87171"} strokeWidth={2.2} strokeDasharray={topo.edges[li]?.ok ? "" : "6 4"} />
              )) : null;
            })}
            {[
              { x: 110, y: 95, n: topo.nodes[0] },
              { x: 300, y: 95, n: topo.nodes[1] },
              { x: 490, y: 95, n: topo.nodes[2] },
              { x: 300, y: 28, n: topo.nodes[3] },
              { x: 660, y: 95, n: topo.nodes[4] },
            ].map((p) => (
              <g key={p.n.id}>
                <rect x={p.x - 62} y={p.y - 20} width={124} height={40} rx={8} fill="#0f172a" stroke={p.n.healthy ? "#10b981" : "#ef4444"} strokeWidth={2} />
                <text x={p.x} y={p.y - 2} textAnchor="middle" fill="#f8fafc" fontSize="11" fontWeight="700" fontFamily="ui-monospace, monospace">{p.n.id} ({p.n.healthy ? "UP" : "DOWN"})</text>
                <text x={p.x} y={p.y + 12} textAnchor="middle" fill="#94a3b8" fontSize="9.5">{p.n.tech}</text>
              </g>
            ))}
          </svg>
          <div className="row" style={{ marginTop: "0.6rem", flexWrap: "wrap", gap: "0.4rem" }}>
            <small style={{ color: "var(--muted)" }}>Chaos Drills:</small>
            <button className="btn btn-sm" onClick={() => injectChaos("nginx-down")}>Break Nginx</button>
            <button className="btn btn-sm" onClick={() => injectChaos("apache-down")}>Break Apache</button>
            <button className="btn btn-sm" onClick={() => injectChaos("db-down")}>Break Postgres</button>
            <button className="btn btn-sm" onClick={() => injectChaos("ufw-off")}>Disable UFW</button>
            <button className="btn btn-sm" onClick={() => injectChaos("sysctl-drift")}>Drift sysctl</button>
            <button className="btn btn-sm btn-primary" onClick={healChaos}>Heal All</button>
          </div>
          {chaosNote && <div style={{ marginTop: "0.4rem", fontSize: 12.5, color: "#fbbf24" }}>{chaosNote}</div>}
        </div>
      )}
    </section>
  );
}
