import { useEffect, useRef } from "react";
import { Terminal } from "@xterm/xterm";
import { FitAddon } from "@xterm/addon-fit";
import { isWasmMode } from "./otaWasm";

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

const WASM_FILES: Record<string, string> = {
  "/root/README.txt":
    "Welcome to linux-forge WASM Nightly (in-browser shell)!\nRun 'help' or 'man <cmd>'.\nFor full 7,082-lab live grading & real Ubuntu/Docker containers, install locally:\n  curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up\n",
  "/etc/os-release": 'PRETTY_NAME="Ubuntu 24.04.2 LTS (Browser WASM Preview)"\nNAME="Ubuntu"\nVERSION_ID="24.04"\n',
  "/etc/hostname": "browser-wasm-01\n",
};

const WASM_MAN: Record<string, string> = {
  "ansible-playbook": "ANSIBLE-PLAYBOOK(1)\n  ansible-playbook --syntax-check playbook.yml\n  ansible-playbook --check playbook.yml\n  ansible-playbook -i localhost, -c local playbook.yml",
  terraform: "TERRAFORM(1)\n  terraform init | validate | plan | apply | state list | destroy",
  kubectl: "KUBECTL(1)\n  kubectl get pods -A | get svc -A | describe pod <name> | logs <name>",
  apachectl: "APACHECTL(8)\n  apachectl configtest | -S | -M | reload",
  nginx: "NGINX(8)\n  nginx -t | -T | -s reload",
  sed: "SED(1)\n  sed -i 's|OLD|NEW|g' <file>",
  grep: "GREP(1)\n  grep -n 'pattern' <file> | grep -nE 'a|b' <file>",
  chmod: "CHMOD(1)\n  chmod 0640 file | chmod +x script.sh | chmod 2770 /shared",
  systemctl: "SYSTEMCTL(1)\n  systemctl daemon-reload | enable --now <unit> | status <unit>",
};

function runWasmCmd(raw: string, cwd: string, history: string[]): { out: string; clear?: boolean; nextCwd?: string } {
  const line = raw.trim();
  if (!line) return { out: "" };
  const parts = line.split(/\s+/);
  const cmd = parts[0];
  const args = parts.slice(1);
  switch (cmd) {
    case "clear":
      return { out: "", clear: true };
    case "help":
      return {
        out: [
          "linux-forge WASM Nightly — In-Browser Preview Shell",
          "───────────────────────────────────────────────────",
          "Built-ins : help  man <cmd>  ls  pwd  cd  cat  echo  date",
          "            whoami  id  hostname  uname  history  clear  exit",
          "Inspect   : Try 'cat /root/README.txt' or 'man ansible-playbook'",
          "Note      : Live root sandbox & Docker/Apple container grading require local install:",
          "            curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up",
        ].join("\r\n"),
      };
    case "man":
      if (!args[0]) return { out: "Usage: man <cmd> (try: ansible-playbook, terraform, kubectl, apachectl, nginx, sed, grep, chmod, systemctl)" };
      return { out: (WASM_MAN[args[0]] || `No preview man entry for ${args[0]}. Run 'help'.`).replace(/\n/g, "\r\n") };
    case "whoami":
      return { out: "root" };
    case "id":
      return { out: "uid=0(root) gid=0(root) groups=0(root)" };
    case "hostname":
      return { out: "browser-wasm-01" };
    case "uname":
      return { out: args.includes("-a") ? "Linux browser-wasm-01 6.8.0-wasm #1 SMP wasm32 GNU/Linux" : "Linux" };
    case "date":
      return { out: new Date().toUTCString() };
    case "pwd":
      return { out: cwd };
    case "cd": {
      const target = !args[0] || args[0] === "~" ? "/root" : args[0].startsWith("/") ? args[0] : `${cwd.replace(/\/$/, "")}/${args[0]}`;
      return { out: "", nextCwd: target };
    }
    case "ls":
      if (args.includes("-la") || args.includes("-l")) {
        return {
          out: [
            "total 8",
            "drwxr-xr-x 2 root root 4096 Dec 29 10:00 .",
            "drwxr-xr-x 9 root root 4096 Dec 29 10:00 ..",
            "-rw-r--r-- 1 root root  248 Dec 29 10:00 README.txt",
          ].join("\r\n"),
        };
      }
      return { out: "README.txt" };
    case "cat": {
      const fp = args[0] ? (args[0].startsWith("/") ? args[0] : `${cwd.replace(/\/$/, "")}/${args[0]}`) : "";
      if (fp && WASM_FILES[fp]) return { out: WASM_FILES[fp].replace(/\n/g, "\r\n").trimEnd() };
      return { out: `cat: ${args[0] || ""}: preview shell only holds /root/README.txt & /etc/os-release (install locally for full live lab filesystem)` };
    }
    case "echo":
      return { out: args.join(" ") };
    case "history":
      return { out: history.map((h, i) => `  ${i + 1}  ${h}`).join("\r\n") };
    case "kubectl":
    case "apachectl":
    case "nginx":
    case "ansible-playbook":
    case "terraform":
      return {
        out: `[WASM preview] '${line}' runs live against real staged configs in local linux-forge:\r\n  curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up`,
      };
    case "exit":
      return { out: "Session stays active in browser preview." };
    default:
      return { out: `bash: ${cmd}: not in WASM preview shell (run 'help' or install linux-forge locally for all 100+ tools)` };
  }
}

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
      let cwd = "/root";
      let line = "";
      const history: string[] = [];
      let histIdx = -1;
      const prompt = () => `\x1b[1;31mroot@browser-wasm-01\x1b[0m:\x1b[1;34m${cwd === "/root" ? "~" : cwd}\x1b[0m# `;

      term.write("\x1b[1;36mlinux-forge WASM Nightly\x1b[0m — in-browser preview terminal (no server required)\r\n");
      term.write("Type \x1b[1mhelp\x1b[0m or \x1b[1mman <cmd>\x1b[0m. Install locally for live root sandbox & real Docker/Apple containers.\r\n\r\n");
      term.write(prompt());

      const execLine = (cmd: string) => {
        if (cmd.trim()) history.push(cmd.trim());
        histIdx = history.length;
        const res = runWasmCmd(cmd, cwd, history);
        if (res.nextCwd) cwd = res.nextCwd;
        if (res.clear) {
          term.clear();
        } else if (res.out) {
          term.write(res.out + "\r\n");
        }
        term.write(prompt());
      };

      wasmExecRef.current = (cmd: string) => {
        term.write(cmd + "\r\n");
        execLine(cmd);
      };

      const sub = term.onData((data) => {
        if (data === "\r") {
          term.write("\r\n");
          const cur = line;
          line = "";
          execLine(cur);
        } else if (data === "\u007f" || data === "\b") {
          if (line.length > 0) {
            line = line.slice(0, -1);
            term.write("\b \b");
          }
        } else if (data === "\u001b[A") {
          if (history.length > 0 && histIdx > 0) {
            histIdx--;
            term.write("\r\x1b[2K" + prompt() + history[histIdx]);
            line = history[histIdx];
          }
        } else if (data === "\u001b[B") {
          if (histIdx < history.length - 1) {
            histIdx++;
            term.write("\r\x1b[2K" + prompt() + history[histIdx]);
            line = history[histIdx];
          } else {
            histIdx = history.length;
            term.write("\r\x1b[2K" + prompt());
            line = "";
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
