import { useEffect, useRef } from "react";
import { Terminal } from "@xterm/xterm";
import { FitAddon } from "@xterm/addon-fit";

interface Props {
  sessionSeed?: string;
}

export function TerminalPane({ sessionSeed }: Props) {
  const hostRef = useRef<HTMLDivElement>(null);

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

    const proto = location.protocol === "https:" ? "wss:" : "ws:";
    const ws = new WebSocket(`${proto}//${location.host}/api/terminal`);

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
      ws.close();
      term.dispose();
    };
  }, [sessionSeed]);

  return <div ref={hostRef} className="term-box" />;
}
