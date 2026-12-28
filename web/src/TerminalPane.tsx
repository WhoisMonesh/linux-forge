import { useEffect, useRef } from "react";
import { Terminal } from "@xterm/xterm";
import { FitAddon } from "@xterm/addon-fit";

interface Props {
  sessionSeed?: string;
  quickCmd?: { text: string; seq: number } | null;
  fontSize?: number;
  showQuickChips?: boolean;
}

const QUICK_CHIPS = [
  { label: "ls -la", cmd: "ls -la" },
  { label: "help", cmd: "help" },
  { label: "man", cmd: "man" },
  { label: "kubectl pods", cmd: "kubectl get pods -A" },
  { label: "apachectl -t", cmd: "apachectl configtest" },
  { label: "nginx -t", cmd: "nginx -t" },
  { label: "clear", cmd: "clear" },
];

export function TerminalPane({ sessionSeed, quickCmd, fontSize = 13.5, showQuickChips = true }: Props) {
  const hostRef = useRef<HTMLDivElement>(null);
  const wsRef = useRef<WebSocket | null>(null);
  const termRef = useRef<Terminal | null>(null);
  const fitRef = useRef<FitAddon | null>(null);

  useEffect(() => {
    const el = hostRef.current;
    if (!el) return;

    const term = new Terminal({
      cursorBlink: true,
      fontSize: 13.5,
      fontFamily: 'ui-monospace, SFMono-Regular, "JetBrains Mono", Menlo, Monaco, Consolas, monospace',
      theme: {
        background: "#070b10",
        foreground: "#e6edf3",
        cursor: "#10b981",
        selectionBackground: "rgba(16,185,129,0.28)",
        red: "#f87171",
        green: "#34d399",
        yellow: "#fbbf24",
        blue: "#60a5fa",
        cyan: "#22d3ee",
      },
    });
    const fit = new FitAddon();
    term.loadAddon(fit);
    term.open(el);
    fit.fit();
    termRef.current = term;
    fitRef.current = fit;

    const proto = location.protocol === "https:" ? "wss:" : "ws:";
    const ws = new WebSocket(`${proto}//${location.host}/api/terminal`);
    wsRef.current = ws;

    ws.onmessage = (ev) => {
      if (typeof ev.data === "string") term.write(ev.data);
    };
    ws.onclose = () => {
      term.write("\r\n\x1b[33m[disconnected — switch tabs or refresh to reconnect]\x1b[0m\r\n");
    };
    const sub = term.onData((data) => {
      if (ws.readyState === WebSocket.OPEN) ws.send(data);
    });
    const onResize = () => {
      fit.fit();
      if (ws.readyState === WebSocket.OPEN) {
        ws.send(JSON.stringify({ type: "resize", cols: term.cols, rows: term.rows }));
      }
    };
    const ro = new ResizeObserver(onResize);
    ro.observe(el);

    return () => {
      ro.disconnect();
      sub.dispose();
      wsRef.current = null;
      termRef.current = null;
      fitRef.current = null;
      ws.close();
      term.dispose();
    };
  }, [sessionSeed]);

  useEffect(() => {
    if (termRef.current) {
      termRef.current.options.fontSize = fontSize;
      fitRef.current?.fit();
    }
  }, [fontSize]);

  const sendCmd = (cmd: string) => {
    const ws = wsRef.current;
    if (ws && ws.readyState === WebSocket.OPEN) {
      const normalized = cmd
        .split(/\r?\n/)
        .map((ln) => ln.trim())
        .filter(Boolean)
        .join("\r");
      ws.send(normalized + "\r");
    }
  };

  useEffect(() => {
    if (quickCmd && quickCmd.text) {
      sendCmd(quickCmd.text);
    }
  }, [quickCmd]);

  return (
    <div style={{ display: "flex", flexDirection: "column", flex: 1, minHeight: 0 }}>
      {showQuickChips && (
        <div
          style={{
            display: "flex",
            gap: 6,
            flexWrap: "wrap",
            padding: "6px 8px",
            background: "#0b111a",
            borderBottom: "1px solid rgba(148,163,184,0.14)",
          }}
        >
          {QUICK_CHIPS.map((c) => (
            <button
              key={c.label}
              type="button"
              className="btn btn-sm btn-ghost"
              style={{ fontSize: 11, padding: "2px 8px", fontFamily: "ui-monospace, monospace" }}
              onClick={() => sendCmd(c.cmd)}
            >
              {c.label}
            </button>
          ))}
        </div>
      )}
      <div ref={hostRef} className="term-box" style={{ flex: 1, minHeight: 0 }} />
    </div>
  );
}
