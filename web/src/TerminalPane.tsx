import { useEffect, useRef } from "react";
import { Terminal } from "@xterm/xterm";
import { FitAddon } from "@xterm/addon-fit";
import { isWasmMode } from "./otaWasm";
import { completeWasmInput, execWasmScript, getVState } from "./wasmRuntime";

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
  const wasmExecRef = useRef<((cmd: string) => void) | null>(null);
  const termRef = useRef<Terminal | null>(null);
  const fitRef = useRef<FitAddon | null>(null);

  useEffect(() => {
    const el = hostRef.current;
    if (!el) return;

    const term = new Terminal({
      cursorBlink: true,
      fontSize,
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

    const ro = new ResizeObserver(() => {
      fit.fit();
      if (wsRef.current?.readyState === WebSocket.OPEN) {
        wsRef.current.send(JSON.stringify({ type: "resize", cols: term.cols, rows: term.rows }));
      }
    });
    ro.observe(el);

    if (isWasmMode()) {
      let line = "";
      let histIdx = getVState().history.length;
      const prompt = () => {
        const st = getVState();
        const cwd = st.cwd === "/root" ? "~" : st.cwd;
        return `\x1b[1;31mroot@${st.hostname}\x1b[0m:\x1b[1;34m${cwd}\x1b[0m# `;
      };

      term.write("\x1b[1;36mlinux-forge WASM Nightly\x1b[0m — Ubuntu 24.04.2 LTS (live in-browser root lab)\r\n");
      term.write("All staged files, edits, checks & audit logs run live in your browser! Type \x1b[1mhelp\x1b[0m or \x1b[1mman <cmd>\x1b[0m.\r\n\r\n");
      term.write(prompt());

      const execLine = (cmd: string) => {
        const res = execWasmScript(cmd, true);
        histIdx = getVState().history.length;
        if (res.clear) {
          term.clear();
        } else {
          if (res.stdout) term.write(res.stdout.replace(/\n/g, "\r\n"));
          if (res.stderr) term.write(`\x1b[31m${res.stderr.replace(/\n/g, "\r\n")}\x1b[0m`);
        }
        term.write(prompt());
      };

      wasmExecRef.current = (cmd: string) => {
        term.write(cmd + "\r\n");
        execLine(cmd);
      };

      const sub = term.onData((data) => {
        const hist = getVState().history;
        if (data === "\u0003") {
          // Ctrl+C: cancel current line
          line = "";
          term.write("^C\r\n" + prompt());
        } else if (data === "\u000c") {
          // Ctrl+L: clear screen and redraw prompt + line
          term.clear();
          term.write(prompt() + line);
        } else if (data === "\u0015") {
          // Ctrl+U: clear current input line
          line = "";
          term.write("\r\x1b[2K" + prompt());
        } else if (data === "\r" || data === "\n") {
          term.write("\r\n");
          const cur = line;
          line = "";
          execLine(cur);
        } else if (data === "\t") {
          // Tab autocomplete for commands and virtual FS paths
          const matches = completeWasmInput(line);
          if (matches.length === 1) {
            const parts = line.split(/\s+/);
            parts[parts.length - 1] = matches[0];
            line = parts.join(" ");
            term.write("\r\x1b[2K" + prompt() + line);
          } else if (matches.length > 1) {
            term.write("\r\n" + matches.slice(0, 24).join("  ") + "\r\n" + prompt() + line);
          }
        } else if (data === "\u0012") {
          // Ctrl+R reverse search against command history
          const q = line.trim();
          const hit = [...hist].reverse().find((h) => !q || h.includes(q));
          if (hit) {
            line = hit;
            term.write("\r\x1b[2K" + prompt() + line);
          } else {
            term.write("\r\x1b[2K(reverse-i-search): not found\r\n" + prompt() + line);
          }
        } else if (data === "\u007f" || data === "\b") {
          if (line.length > 0) {
            line = line.slice(0, -1);
            term.write("\b \b");
          }
        } else if (data === "\u001b[A") {
          if (hist.length > 0 && histIdx > 0) {
            histIdx--;
            term.write("\r\x1b[2K" + prompt() + hist[histIdx]);
            line = hist[histIdx];
          }
        } else if (data === "\u001b[B") {
          if (histIdx < hist.length - 1) {
            histIdx++;
            term.write("\r\x1b[2K" + prompt() + hist[histIdx]);
            line = hist[histIdx];
          } else {
            histIdx = hist.length;
            term.write("\r\x1b[2K" + prompt());
            line = "";
          }
        } else if (data.includes("\r") || data.includes("\n")) {
          // Multi-line or newline-terminated paste
          const norm = data.replace(/\r\n/g, "\n").replace(/\r/g, "\n");
          const parts = norm.split("\n");
          for (let i = 0; i < parts.length - 1; i++) {
            const seg = parts[i];
            term.write(seg + "\r\n");
            const cmd = line + seg;
            line = "";
            execLine(cmd);
          }
          const tail = parts[parts.length - 1];
          if (tail) {
            line += tail;
            term.write(tail);
          }
        } else if (data >= " ") {
          line += data;
          term.write(data);
        }
      });

      return () => {
        ro.disconnect();
        sub.dispose();
        wasmExecRef.current = null;
        termRef.current = null;
        fitRef.current = null;
        term.dispose();
      };
    }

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
    if (isWasmMode() && wasmExecRef.current) {
      cmd
        .split(/\r?\n/)
        .map((ln) => ln.trim())
        .filter(Boolean)
        .forEach((ln) => wasmExecRef.current?.(ln));
      return;
    }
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
