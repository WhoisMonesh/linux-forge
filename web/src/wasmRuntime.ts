// Full client-side virtual Linux filesystem, shell engine, IaC/middleware validators,
// live command audit log, and declarative grader for linux-forge WASM Nightly.
import type { AuditEntry, CheckResult, LabFileInfo, SystemOverview } from "./api";
import { md5Hex, sha256Hex } from "./wasmHash";

export interface VFile {
  content: string;
  mode: number;
  owner: string;
  group: string;
  symlink?: string;
}

export interface VUnit {
  name: string;
  active: string;
  subState: string;
  enabled: boolean;
  loadState: string;
  mainPid: number;
}

export interface VUser {
  name: string;
  uid: number;
  gid: number;
  shell: string;
  home: string;
  locked: boolean;
  groups: string[];
}

export interface VContainer {
  id: string;
  name: string;
  image: string;
  status: string;
  running: boolean;
  ports: string;
}

export interface VState {
  hostname: string;
  cwd: string;
  stagedFor?: string;
  files: Record<string, VFile>;
  dirs: string[];
  users: Record<string, VUser>;
  groups: Record<string, { name: string; gid: number; members: string[] }>;
  units: Record<string, VUnit>;
  ufwEnabled: boolean;
  ufwDefault: string;
  ufwRules: { num: number; to: string; action: string; from: string }[];
  sysctl: Record<string, string>;
  packages: Record<string, { version: string; installed: boolean }>;
  containers: VContainer[];
  env?: Record<string, string>;
  baseline?: Record<string, string>;
  audit: AuditEntry[];
  history: string[];
}

export interface WasmCheckSpec {
  id: string;
  desc: string;
  kind: string;
  points: number;
  path?: string;
  contains?: string;
  regex?: string;
  absent?: boolean;
  minLines?: number;
  mode?: string;
  owner?: string;
  target?: string;
  user?: string;
  group?: string;
  shell?: string;
  key?: string;
  section?: string;
  equals?: string;
  action?: string;
  command?: string;
  expect?: string;
  port?: number;
  url?: string;
  status?: number;
}

const STATE_KEY = "lf.wasm.fs.v2";

function defaultState(hostname = "wasm-prod-01"): VState {
  return {
    hostname,
    cwd: "/root",
    dirs: [
      "/", "/root", "/tmp", "/etc", "/etc/ssh", "/etc/ssh/sshd_config.d",
      "/etc/sudoers.d", "/etc/sysctl.d", "/etc/apache2", "/etc/apache2/sites-available",
      "/etc/apache2/sites-enabled", "/etc/nginx", "/etc/nginx/sites-available",
      "/etc/nginx/sites-enabled", "/etc/haproxy", "/etc/systemd", "/etc/systemd/system",
      "/etc/audit", "/etc/audit/rules.d", "/etc/bind", "/etc/bind/zones",
      "/opt", "/usr", "/usr/local", "/usr/local/bin", "/var", "/var/log", "/var/www", "/var/www/html",
      "/home", "/home/student", "/home/ops",
    ],
    files: {
      "/root/README.txt": {
        content: "Welcome to linux-forge WASM Nightly (in-browser Linux simulator)!\nRun 'help' or 'man <cmd>'. All staged files, edits, and grading run live in your browser.\n",
        mode: 0o644, owner: "root", group: "root",
      },
      "/etc/hostname": { content: hostname + "\n", mode: 0o644, owner: "root", group: "root" },
      "/etc/os-release": { content: 'PRETTY_NAME="Ubuntu 24.04.2 LTS (Browser WASM)"\nNAME="Ubuntu"\nVERSION_ID="24.04"\n', mode: 0o644, owner: "root", group: "root" },
      "/etc/hosts": { content: `127.0.0.1 localhost\n10.20.30.10 ${hostname}\n10.20.30.25 db.internal\n`, mode: 0o644, owner: "root", group: "root" },
      "/etc/fstab": { content: "UUID=e1b8d4a0 / ext4 defaults 0 1\nUUID=7A3C-91F2 /boot/efi vfat defaults 0 1\n", mode: 0o644, owner: "root", group: "root" },
      "/etc/ssh/sshd_config": { content: "Port 22\nPermitRootLogin yes\nPasswordAuthentication yes\nPubkeyAuthentication yes\n", mode: 0o644, owner: "root", group: "root" },
      "/etc/nginx/nginx.conf": { content: "user www-data;\nworker_processes auto;\nhttp {\n    include /etc/nginx/sites-enabled/*;\n}\n", mode: 0o644, owner: "root", group: "root" },
    },
    users: {
      root: { name: "root", uid: 0, gid: 0, shell: "/bin/bash", home: "/root", locked: false, groups: ["root"] },
      student: { name: "student", uid: 1000, gid: 1000, shell: "/bin/bash", home: "/home/student", locked: false, groups: ["student", "sudo"] },
      ops: { name: "ops", uid: 1001, gid: 1001, shell: "/bin/bash", home: "/home/ops", locked: false, groups: ["ops", "sudo", "docker"] },
      "www-data": { name: "www-data", uid: 33, gid: 33, shell: "/usr/sbin/nologin", home: "/var/www", locked: true, groups: ["www-data"] },
    },
    groups: {
      root: { name: "root", gid: 0, members: ["root"] },
      sudo: { name: "sudo", gid: 27, members: ["student", "ops"] },
      docker: { name: "docker", gid: 998, members: ["ops"] },
      student: { name: "student", gid: 1000, members: ["student"] },
      ops: { name: "ops", gid: 1001, members: ["ops"] },
    },
    units: {
      "sshd.service": { name: "sshd.service", active: "active", subState: "running", enabled: true, loadState: "loaded", mainPid: 812 },
      "nginx.service": { name: "nginx.service", active: "active", subState: "running", enabled: true, loadState: "loaded", mainPid: 1124 },
      "apache2.service": { name: "apache2.service", active: "active", subState: "running", enabled: true, loadState: "loaded", mainPid: 1180 },
      "cron.service": { name: "cron.service", active: "active", subState: "running", enabled: true, loadState: "loaded", mainPid: 745 },
      "docker.service": { name: "docker.service", active: "active", subState: "running", enabled: true, loadState: "loaded", mainPid: 1301 },
      "postgresql.service": { name: "postgresql.service", active: "active", subState: "running", enabled: true, loadState: "loaded", mainPid: 1450 },
      "redis.service": { name: "redis.service", active: "inactive", subState: "dead", enabled: false, loadState: "loaded", mainPid: 0 },
    },
    ufwEnabled: true,
    ufwDefault: "deny",
    ufwRules: [{ num: 1, to: "22/tcp", action: "ALLOW IN", from: "Anywhere" }],
    sysctl: {
      "net.ipv4.ip_forward": "0",
      "net.ipv4.tcp_syncookies": "1",
      "net.core.somaxconn": "128",
      "vm.swappiness": "60",
      "net.ipv4.conf.all.rp_filter": "1",
    },
    packages: {
      "openssh-server": { version: "1:9.6p1", installed: true },
      nginx: { version: "1.24.0", installed: true },
      apache2: { version: "2.4.58", installed: true },
      curl: { version: "8.5.0", installed: true },
      git: { version: "2.43.0", installed: true },
      tmux: { version: "3.4-1build1", installed: false },
      htop: { version: "3.3.0-4build1", installed: false },
      tree: { version: "2.1.1-2ubuntu3", installed: false },
      fail2ban: { version: "1.0.2-3", installed: false },
      rsync: { version: "3.2.7-1ubuntu1", installed: false },
      certbot: { version: "2.9.0-1", installed: false },
    },
    containers: defaultContainers(),
    env: {
      HOME: "/root",
      USER: "root",
      SHELL: "/bin/bash",
      PATH: "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
      TERM: "xterm-256color",
    },
    audit: [],
    history: [],
  };
}

function defaultContainers(): VContainer[] {
  return [
    { id: "a4f91c2e7b01", name: "api-gateway", image: "nginx:1.25-alpine", status: "Up 3 hours", running: true, ports: "0.0.0.0:8080->80/tcp" },
    { id: "d8e23b04f192", name: "metrics-agent", image: "prom/node-exporter:v1.8.2", status: "Up 3 hours", running: true, ports: "0.0.0.0:9100->9100/tcp" },
    { id: "7c109a55e8d4", name: "redis-cache", image: "redis:7-alpine", status: "Exited (0) 2 hours ago", running: false, ports: "" },
  ];
}

function ensureContainers(st: VState): VContainer[] {
  if (!Array.isArray(st.containers)) st.containers = defaultContainers();
  return st.containers;
}

function ensureEnv(st: VState): Record<string, string> {
  if (!st.env || typeof st.env !== "object") {
    st.env = {
      HOME: "/root",
      USER: "root",
      SHELL: "/bin/bash",
      PATH: "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
      TERM: "xterm-256color",
    };
  }
  return st.env;
}

export function markVStateStaged(sessionKey: string): void {
  const st = getVState();
  st.stagedFor = sessionKey;
  saveVState();
}

let cachedState: VState | null = null;

export function getVState(): VState {
  if (cachedState) return cachedState;
  try {
    const raw = localStorage.getItem(STATE_KEY);
    if (raw) {
      cachedState = JSON.parse(raw) as VState;
      return cachedState;
    }
  } catch {
    // ignore corrupt state
  }
  cachedState = defaultState();
  saveVState();
  return cachedState;
}

function saveVState(): void {
  if (!cachedState) return;
  try {
    localStorage.setItem(STATE_KEY, JSON.stringify(cachedState));
  } catch {
    // quota fallback: trim audit
    cachedState.audit = cachedState.audit.slice(-25);
    try { localStorage.setItem(STATE_KEY, JSON.stringify(cachedState)); } catch { /* noop */ }
  }
}

export function resetVState(hostname = "wasm-prod-01"): VState {
  cachedState = defaultState(hostname);
  saveVState();
  return cachedState;
}

function resolvePath(cwd: string, p: string): string {
  if (!p) return cwd;
  if (p === "~") return "/root";
  if (p.startsWith("~/")) return "/root/" + p.slice(2);
  const full = p.startsWith("/") ? p : `${cwd.replace(/\/$/, "")}/${p}`;
  const out: string[] = [];
  for (const seg of full.split("/")) {
    if (!seg || seg === ".") continue;
    if (seg === "..") out.pop();
    else out.push(seg);
  }
  return "/" + out.join("/");
}

function ensureDir(st: VState, dir: string): void {
  const clean = resolvePath("/", dir);
  const parts = clean.split("/").filter(Boolean);
  let cur = "";
  if (!st.dirs.includes("/")) st.dirs.push("/");
  for (const p of parts) {
    cur += "/" + p;
    if (!st.dirs.includes(cur)) st.dirs.push(cur);
  }
}

function parentOf(p: string): string {
  const idx = p.lastIndexOf("/");
  return idx <= 0 ? "/" : p.slice(0, idx);
}

function tokenize(line: string): string[] {
  const out: string[] = [];
  let cur = "";
  let q: "'" | '"' | "" = "";
  for (let i = 0; i < line.length; i++) {
    const ch = line[i];
    if (q) {
      if (ch === q) q = "";
      else cur += ch;
    } else if (ch === "'" || ch === '"') {
      q = ch;
    } else if (/\s/.test(ch)) {
      if (cur) { out.push(cur); cur = ""; }
    } else {
      cur += ch;
    }
  }
  if (cur) out.push(cur);
  return out;
}

function countLines(text: string): number {
  const t = text.replace(/\n+$/, "");
  return t ? t.split("\n").length : 0;
}

function splitShell(input: string, sep: "&&" | "|"): string[] {
  const out: string[] = [];
  let cur = "";
  let q: "'" | '"' | "" = "";
  for (let i = 0; i < input.length; i++) {
    const ch = input[i];
    if (q) {
      cur += ch;
      if (ch === q && input[i - 1] !== "\\") q = "";
      continue;
    }
    if (ch === "'" || ch === '"') {
      q = ch;
      cur += ch;
      continue;
    }
    if (sep === "&&" && ch === "&" && input[i + 1] === "&") {
      out.push(cur);
      cur = "";
      i++;
      continue;
    }
    if (sep === "|" && ch === "|") {
      if (input[i + 1] === "|") {
        cur += "||";
        i++;
        continue;
      }
      out.push(cur);
      cur = "";
      continue;
    }
    cur += ch;
  }
  out.push(cur);
  return out;
}

function recordAudit(st: VState, command: string, exitCode: number): void {
  const trimmed = command.trim();
  if (!trimmed || trimmed.includes("\n") || trimmed.length > 220) return;
  st.audit.push({
    time: new Date().toISOString().slice(11, 19),
    user: "root",
    cwd: st.cwd,
    command: trimmed,
    exitCode,
  });
  if (st.audit.length > 100) st.audit = st.audit.slice(-100);
}

function listChildren(st: VState, dir: string): { name: string; isDir: boolean; mode: number; size: number }[] {
  const clean = resolvePath(st.cwd, dir);
  const pfx = clean === "/" ? "/" : clean + "/";
  const seen = new Map<string, { name: string; isDir: boolean; mode: number; size: number }>();
  for (const d of st.dirs) {
    if (d.startsWith(pfx) && d !== clean) {
      const rest = d.slice(pfx.length);
      const name = rest.split("/")[0];
      if (!seen.has(name)) seen.set(name, { name, isDir: true, mode: 0o755, size: 4096 });
    }
  }
  for (const [fp, f] of Object.entries(st.files)) {
    if (fp.startsWith(pfx)) {
      const rest = fp.slice(pfx.length);
      if (!rest.includes("/")) {
        seen.set(rest, { name: rest, isDir: false, mode: f.mode, size: f.content.length });
      }
    }
  }
  return Array.from(seen.values()).sort((a, b) => a.name.localeCompare(b.name));
}

function execSingle(st: VState, rawLine: string, stdin = ""): { stdout: string; stderr: string; exitCode: number; clear?: boolean } {
  let line = rawLine.trim();
  if (!line || line.startsWith("#")) return { stdout: "", stderr: "", exitCode: 0 };

  // Discard >/dev/null and 2>&1 redirects simply
  line = line.replace(/\s*2>&1\s*/g, " ").replace(/\s*>\s*\/dev\/null\s*/g, " ").trim();

  // Handle redirection >> or > for echo/printf/cat
  let outFile = "";
  let outAppend = false;
  const redirMatch = line.match(/^(.*?)\s*(>>|>)\s*(\S+)\s*$/);
  if (redirMatch && !redirMatch[1].includes("<<")) {
    line = redirMatch[1].trim();
    outAppend = redirMatch[2] === ">>";
    outFile = resolvePath(st.cwd, redirMatch[3].replace(/^['"]|['"]$/g, ""));
  }

  const tokens = tokenize(line);
  if (tokens.length === 0) return { stdout: "", stderr: "", exitCode: 0 };
  const cmd = tokens[0];
  const args = tokens.slice(1);
  let stdout = "";
  let stderr = "";
  let exitCode = 0;

  const finish = (clear = false) => {
    if (outFile) {
      ensureDir(st, parentOf(outFile));
      const prev = outAppend && st.files[outFile] ? st.files[outFile].content : "";
      st.files[outFile] = {
        content: prev + stdout,
        mode: st.files[outFile]?.mode ?? 0o644,
        owner: st.files[outFile]?.owner ?? "root",
        group: st.files[outFile]?.group ?? "root",
      };
      return { stdout: "", stderr, exitCode, clear };
    }
    return { stdout, stderr, exitCode, clear };
  };

  switch (cmd) {
    case "clear":
      return finish(true);
    case "true":
    case "set":
      return finish();
    case "false":
      exitCode = 1;
      return finish();
    case "help":
      stdout = [
        "linux-forge WASM Nightly — Full In-Browser Linux Simulator",
        "──────────────────────────────────────────────────────────",
        "Files & Edit : ls  cd  pwd  mkdir  touch  rm  cp  mv  ln  stat  cat  head  tail",
        "               echo  printf  grep  sed  awk  cut  sort  uniq  wc  tr  tee  tar",
        "               chmod  chown  setfacl  getfacl  chattr  lsattr  which  find",
        "Users & Sys  : whoami  id  groups  useradd  usermod  groupadd  systemctl  service",
        "               sysctl  journalctl  crontab  visudo  ufw  apt  apt-get  dpkg",
        "               hostname  hostnamectl  timedatectl  lsb_release  uname  date",
        "               ps  df  free  uptime  nproc  lscpu  lsblk  env  export  openssl",
        "Networking   : ip  ss  ping  dig  nslookup  curl",
        "Containers   : docker  podman  kubectl  (in-browser preview state)",
        "Web & MW     : apachectl  nginx  catalina.sh  haproxy  nft",
        "DevOps & IaC : ansible-playbook  terraform  man <cmd>  history  clear",
        "Note         : All edits, staged files & Check Task grading run live in your browser!",
      ].join("\n") + "\n";
      return finish();
    case "man": {
      const m: Record<string, string> = {
        "ansible-playbook": "ANSIBLE-PLAYBOOK(1)\n  ansible-playbook --syntax-check playbook.yml\n  ansible-playbook --check playbook.yml\n  ansible-playbook -i localhost, -c local playbook.yml",
        terraform: "TERRAFORM(1)\n  terraform init | validate | plan | apply | state list | version | --help",
        docker: "DOCKER(1)\n  docker status | info | version | ps [-a] | images | run [-d] [--name N] [-p H:C] IMG\n  docker stop|start|restart|rm|logs|inspect <name> | network ls | volume ls | compose ps",
        podman: "PODMAN(1)\n  Same subcommands as docker (in-browser container preview).",
        kubectl: "KUBECTL(1)\n  kubectl get pods -A | describe pod <name> | logs <name>",
        apachectl: "APACHECTL(8)\n  apachectl configtest | -S | -M | -v | start|stop|restart|reload|status",
        nginx: "NGINX(8)\n  nginx -t | -T | -v | -s reload",
        sed: "SED(1)\n  sed -i 's|OLD|NEW|g' <file>",
        grep: "GREP(1)\n  grep -n 'pattern' <file> | grep -nE 'a|b|c' <file>",
        chmod: "CHMOD(1)\n  chmod 0640 file | chmod +x script.sh | chmod 2770 /shared",
        systemctl: "SYSTEMCTL(1)\n  systemctl daemon-reload | enable --now <unit> | start|stop|restart|disable <unit>",
        ss: "SS(8)\n  ss -tulpn | ss -lnt  (list listening sockets)",
        ip: "IP(8)\n  ip a | ip addr | ip r | ip route | ip link",
        journalctl: "JOURNALCTL(1)\n  journalctl [-u unit] [-n N] [--no-pager]",
      };
      stdout = (args[0] ? m[args[0]] || `No man page for ${args[0]} (type 'help').` : "Usage: man <command>") + "\n";
      return finish();
    }
    case "whoami":
      stdout = "root\n";
      return finish();
    case "id": {
      const u = st.users[args[0] || "root"];
      if (!u) { stderr = `id: '${args[0]}': no such user\n`; exitCode = 1; }
      else stdout = `uid=${u.uid}(${u.name}) gid=${u.gid}(${u.name}) groups=${u.groups.map((g) => `${st.groups[g]?.gid ?? 0}(${g})`).join(",")}\n`;
      return finish();
    }
    case "groups": {
      const u = st.users[args[0] || "root"];
      stdout = (u ? `${u.name} : ${u.groups.join(" ")}` : "") + "\n";
      return finish();
    }
    case "hostname":
      stdout = st.hostname + "\n";
      return finish();
    case "uname":
      stdout = (args.includes("-a") ? `Linux ${st.hostname} 6.8.0-wasm #1 SMP wasm32 GNU/Linux` : "Linux") + "\n";
      return finish();
    case "date":
      stdout = new Date().toUTCString() + "\n";
      return finish();
    case "pwd":
      stdout = st.cwd + "\n";
      return finish();
    case "cd": {
      const target = resolvePath(st.cwd, args[0] || "/root");
      if (!st.dirs.includes(target)) { stderr = `bash: cd: ${args[0]}: No such file or directory\n`; exitCode = 1; }
      else st.cwd = target;
      return finish();
    }
    case "mkdir": {
      for (const a of args) {
        if (!a.startsWith("-")) ensureDir(st, resolvePath(st.cwd, a));
      }
      return finish();
    }
    case "touch": {
      for (const a of args) {
        if (a.startsWith("-")) continue;
        const fp = resolvePath(st.cwd, a);
        ensureDir(st, parentOf(fp));
        if (!st.files[fp]) st.files[fp] = { content: "", mode: 0o644, owner: "root", group: "root" };
      }
      return finish();
    }
    case "echo":
      stdout = args.filter((a) => a !== "-n" && a !== "-e").join(" ") + (args.includes("-n") ? "" : "\n");
      return finish();
    case "printf":
      stdout = (args[0] || "").replace(/\\n/g, "\n").replace(/\\t/g, "\t");
      return finish();
    case "cat": {
      if (args.length === 0) {
        stdout = stdin;
        return finish();
      }
      for (const a of args) {
        if (a.startsWith("-")) continue;
        const fp = resolvePath(st.cwd, a);
        if (st.files[fp]) stdout += st.files[fp].content;
        else { stderr += `cat: ${a}: No such file or directory\n`; exitCode = 1; }
      }
      return finish();
    }
    case "head":
    case "tail": {
      let n = 10;
      let fileArg = "";
      for (let i = 0; i < args.length; i++) {
        if (args[i] === "-n" && args[i + 1]) { n = parseInt(args[++i], 10) || 10; }
        else if (!args[i].startsWith("-")) fileArg = args[i];
      }
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      const lines = text.replace(/\n$/, "").split("\n");
      stdout = (cmd === "head" ? lines.slice(0, n) : lines.slice(-n)).join("\n") + "\n";
      return finish();
    }
    case "ls": {
      const long = args.some((a) => a.startsWith("-") && a.includes("l"));
      const all = args.some((a) => a.startsWith("-") && a.includes("a"));
      const target = args.find((a) => !a.startsWith("-")) || st.cwd;
      const tp = resolvePath(st.cwd, target);
      if (st.files[tp]) {
        const f = st.files[tp];
        stdout = long ? `-${f.mode.toString(8)} 1 ${f.owner} ${f.group} ${f.content.length} ${target}\n` : target + "\n";
        return finish();
      }
      if (!st.dirs.includes(tp)) {
        stderr = `ls: cannot access '${target}': No such file or directory\n`;
        exitCode = 2;
        return finish();
      }
      const items = listChildren(st, tp);
      if (long) {
        const out: string[] = [];
        if (all) {
          out.push("drwxr-xr-x 2 root root 4096 .");
          out.push("drwxr-xr-x 2 root root 4096 ..");
        }
        for (const it of items) {
          const t = it.isDir ? "d" : "-";
          out.push(`${t}${it.mode.toString(8).padStart(4, "0")} 1 root root ${String(it.size).padStart(5, " ")} ${it.name}`);
        }
        stdout = out.join("\n") + "\n";
      } else {
        stdout = items.map((i) => i.name).join("  ") + (items.length ? "\n" : "");
      }
      return finish();
    }
    case "grep": {
      let showNum = false;
      let ext = false;
      let icase = false;
      const pos: string[] = [];
      for (const a of args) {
        if (a.startsWith("-") && a.length > 1) {
          if (a.includes("n")) showNum = true;
          if (a.includes("E")) ext = true;
          if (a.includes("i")) icase = true;
        } else pos.push(a);
      }
      const pat = pos[0] || "";
      const fileArg = pos[1];
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content : stdin;
      if (text === undefined) { stderr = `grep: ${fileArg}: No such file or directory\n`; exitCode = 2; return finish(); }
      let re: RegExp | null = null;
      if (ext) {
        try { re = new RegExp(pat, icase ? "i" : ""); } catch { re = null; }
      }
      const hits: string[] = [];
      text.split("\n").forEach((ln, idx) => {
        const matched = re ? re.test(ln) : (icase ? ln.toLowerCase().includes(pat.toLowerCase()) : ln.includes(pat));
        if (matched) hits.push(showNum ? `${idx + 1}:${ln}` : ln);
      });
      if (hits.length === 0) exitCode = 1;
      else stdout = hits.join("\n") + "\n";
      return finish();
    }
    case "sed": {
      let inPlace = false;
      const pos: string[] = [];
      for (const a of args) {
        if (a === "-i" || a.startsWith("-i.")) inPlace = true;
        else if (a === "-E" || a === "-r" || a === "-n") { /* ignore */ }
        else pos.push(a);
      }
      const expr = pos[0] || "";
      const fileArg = pos[1];
      if (!fileArg || !st.files[resolvePath(st.cwd, fileArg)]) {
        stderr = `sed: can't read ${fileArg || ""}: No such file or directory\n`;
        exitCode = 2;
        return finish();
      }
      const fp = resolvePath(st.cwd, fileArg);
      let text = st.files[fp].content;
      if (expr.startsWith("s") && expr.length >= 4) {
        const sep = expr[1];
        const parts = expr.slice(2).split(sep);
        if (parts.length >= 2 && parts[0] !== "") {
          const oldStr = parts[0];
          const newStr = parts[1];
          const global = (parts[2] || "").includes("g");
          if (global) text = text.split(oldStr).join(newStr);
          else text = text.replace(oldStr, newStr);
        }
      }
      if (inPlace) st.files[fp].content = text;
      else stdout = text;
      return finish();
    }
    case "chmod": {
      const modeArg = args[0] || "";
      const targets = args.slice(1).filter((a) => !a.startsWith("-"));
      for (const t of targets) {
        const fp = resolvePath(st.cwd, t);
        if (!st.files[fp]) { stderr += `chmod: cannot access '${t}': No such file or directory\n`; exitCode = 1; continue; }
        if (/^[0-7]{3,4}$/.test(modeArg)) {
          st.files[fp].mode = parseInt(modeArg, 8);
        } else if (modeArg.includes("+x")) {
          st.files[fp].mode |= 0o111;
        } else if (modeArg.includes("-x")) {
          st.files[fp].mode &= ~0o111;
        }
      }
      return finish();
    }
    case "chown": {
      const ownerArg = args.find((a) => !a.startsWith("-")) || "";
      const targets = args.filter((a) => !a.startsWith("-")).slice(1);
      const [u, g] = ownerArg.split(":");
      for (const t of targets) {
        const fp = resolvePath(st.cwd, t);
        if (!st.files[fp]) { stderr += `chown: cannot access '${t}': No such file or directory\n`; exitCode = 1; continue; }
        if (u) st.files[fp].owner = u;
        if (g) st.files[fp].group = g;
      }
      return finish();
    }
    case "ln": {
      const targets = args.filter((a) => !a.startsWith("-"));
      if (targets.length >= 2) {
        const src = targets[0];
        const dst = resolvePath(st.cwd, targets[1]);
        ensureDir(st, parentOf(dst));
        st.files[dst] = {
          content: st.files[src]?.content ?? "",
          mode: 0o777, owner: "root", group: "root", symlink: src,
        };
      }
      return finish();
    }
    case "rm": {
      for (const a of args) {
        if (a.startsWith("-")) continue;
        const fp = resolvePath(st.cwd, a);
        delete st.files[fp];
      }
      return finish();
    }
    case "cp": {
      const pos = args.filter((a) => !a.startsWith("-"));
      if (pos.length >= 2) {
        const s = resolvePath(st.cwd, pos[0]);
        const d = resolvePath(st.cwd, pos[1]);
        if (st.files[s]) { ensureDir(st, parentOf(d)); st.files[d] = { ...st.files[s] }; }
      }
      return finish();
    }
    case "mv": {
      const pos = args.filter((a) => !a.startsWith("-"));
      if (pos.length >= 2) {
        const s = resolvePath(st.cwd, pos[0]);
        const d = resolvePath(st.cwd, pos[1]);
        if (st.files[s]) { ensureDir(st, parentOf(d)); st.files[d] = st.files[s]; delete st.files[s]; }
      }
      return finish();
    }
    case "stat": {
      const fp = resolvePath(st.cwd, args[0] || "");
      const f = st.files[fp];
      if (!f) { stderr = `stat: cannot stat '${args[0]}': No such file or directory\n`; exitCode = 1; }
      else stdout = `  File: ${fp}\n  Size: ${f.content.length}  Access: (${f.mode.toString(8).padStart(4, "0")})  Uid: ${f.owner}  Gid: ${f.group}\n`;
      return finish();
    }
    case "which": {
      const bins = new Set([
        "ls", "cat", "grep", "sed", "awk", "cut", "sort", "uniq", "wc", "tr", "tee", "tar",
        "chmod", "chown", "setfacl", "getfacl", "chattr", "lsattr", "systemctl", "service",
        "sysctl", "journalctl", "crontab", "visudo", "ufw", "apachectl", "nginx", "ansible-playbook",
        "terraform", "kubectl", "docker", "podman", "haproxy", "catalina.sh", "apt", "dpkg",
        "useradd", "usermod", "groupadd", "ps", "df", "free", "uptime", "nproc", "lscpu", "lsblk",
        "ss", "ip", "ping", "dig", "nslookup", "curl", "openssl", "env", "hostnamectl", "timedatectl", "lsb_release",
      ]);
      for (const a of args) {
        if (bins.has(a) || st.packages[a]?.installed) stdout += `/usr/bin/${a}\n`;
        else exitCode = 1;
      }
      return finish();
    }
    case "find": {
      const root = resolvePath(st.cwd, args[0] && !args[0].startsWith("-") ? args[0] : st.cwd);
      const nameIdx = args.indexOf("-name");
      const pat = nameIdx >= 0 ? (args[nameIdx + 1] || "").replace(/\*/g, ".*") : "";
      const re = pat ? new RegExp("^" + pat + "$") : null;
      const out = Object.keys(st.files)
        .filter((fp) => fp.startsWith(root === "/" ? "/" : root + "/"))
        .filter((fp) => !re || re.test(fp.split("/").pop() || ""));
      stdout = out.join("\n") + (out.length ? "\n" : "");
      return finish();
    }
    case "useradd": {
      const name = args[args.length - 1];
      if (name && !name.startsWith("-")) {
        const uid = 1002 + Object.keys(st.users).length;
        const shIdx = args.indexOf("-s");
        const shell = shIdx >= 0 ? args[shIdx + 1] : "/bin/bash";
        const gIdx = args.indexOf("-G");
        const extraGroups = gIdx >= 0 ? args[gIdx + 1].split(",") : [];
        st.users[name] = { name, uid, gid: uid, shell, home: `/home/${name}`, locked: false, groups: [name, ...extraGroups] };
        st.groups[name] = { name, gid: uid, members: [name] };
        ensureDir(st, `/home/${name}`);
      }
      return finish();
    }
    case "usermod": {
      const name = args[args.length - 1];
      const u = st.users[name];
      if (u) {
        const gIdx = args.indexOf("-aG");
        if (gIdx >= 0) args[gIdx + 1].split(",").forEach((g) => { if (!u.groups.includes(g)) u.groups.push(g); });
        if (args.includes("-L")) u.locked = true;
        if (args.includes("-U")) u.locked = false;
        const sIdx = args.indexOf("-s");
        if (sIdx >= 0) u.shell = args[sIdx + 1];
      }
      return finish();
    }
    case "groupadd": {
      const g = args[args.length - 1];
      if (g && !g.startsWith("-") && !st.groups[g]) {
        st.groups[g] = { name: g, gid: 1200 + Object.keys(st.groups).length, members: [] };
      }
      return finish();
    }
    case "systemctl": {
      const action = args[0] || "status";
      const unitArg = args.find((a, i) => i > 0 && !a.startsWith("-")) || "";
      const uname = unitArg && !unitArg.includes(".") ? unitArg + ".service" : unitArg;
      if (action === "daemon-reload") { stdout = ""; return finish(); }
      if (!uname) {
        stdout = Object.values(st.units).map((u) => `${u.name.padEnd(22)} ${u.active.padEnd(10)} ${u.enabled ? "enabled" : "disabled"}`).join("\n") + "\n";
        return finish();
      }
      if (!st.units[uname]) {
        st.units[uname] = { name: uname, active: "inactive", subState: "dead", enabled: false, loadState: "loaded", mainPid: 0 };
      }
      const u = st.units[uname];
      if (action === "start" || action === "restart" || action === "reload") { u.active = "active"; u.subState = "running"; u.mainPid = 2200; }
      else if (action === "stop") { u.active = "inactive"; u.subState = "dead"; u.mainPid = 0; }
      else if (action === "enable") {
        u.enabled = true;
        if (args.includes("--now")) { u.active = "active"; u.subState = "running"; u.mainPid = 2200; }
      } else if (action === "disable") u.enabled = false;
      else if (action === "status") stdout = `● ${u.name}\n   Active: ${u.active} (${u.subState})\n   Enabled: ${u.enabled}\n`;
      return finish();
    }
    case "sysctl": {
      for (const a of args) {
        if (a.includes("=")) {
          const [k, v] = a.split("=", 2);
          st.sysctl[k] = v;
          stdout += `${k} = ${v}\n`;
        } else if (!a.startsWith("-")) {
          stdout += `${a} = ${st.sysctl[a] ?? "0"}\n`;
        }
      }
      return finish();
    }
    case "ufw": {
      const sub = args[0] || "status";
      if (sub === "enable") { st.ufwEnabled = true; stdout = "Firewall is active and enabled on system startup\n"; }
      else if (sub === "disable") { st.ufwEnabled = false; stdout = "Firewall stopped\n"; }
      else if (sub === "allow" || sub === "deny") {
        const tgt = args.slice(1).join(" ");
        st.ufwRules.push({ num: st.ufwRules.length + 1, to: tgt, action: sub.toUpperCase() + " IN", from: "Anywhere" });
        stdout = "Rule added\n";
      } else {
        stdout = `Status: ${st.ufwEnabled ? "active" : "inactive"}\n` + st.ufwRules.map((r) => `[${r.num}] ${r.to}  ${r.action}  ${r.from}`).join("\n") + "\n";
      }
      return finish();
    }
    case "apt":
    case "apt-get": {
      const sub = args[0] || "";
      if (sub === "update") stdout = "Hit:1 http://archive.ubuntu.com/ubuntu noble InRelease\nReading package lists... Done\n";
      else if (sub === "install") {
        for (const p of args.slice(1)) {
          if (p.startsWith("-")) continue;
          st.packages[p] = { version: st.packages[p]?.version || "latest", installed: true };
          stdout += `Setting up ${p} ...\n`;
        }
      } else if (sub === "list") {
        stdout = Object.entries(st.packages).filter(([, v]) => v.installed).map(([k, v]) => `${k}/noble ${v.version} [installed]`).join("\n") + "\n";
      }
      return finish();
    }
    case "dpkg": {
      if (args.includes("-l")) {
        stdout = Object.entries(st.packages).filter(([, v]) => v.installed).map(([k, v]) => `ii  ${k.padEnd(18)} ${v.version} amd64`).join("\n") + "\n";
      }
      return finish();
    }
    case "apachectl":
    case "apache2ctl":
    case "httpd": {
      if (args.includes("-h") || args.includes("--help") || args.length === 0) {
        stdout = "Usage: apachectl <configtest|-t|-S|-M|-v|start|stop|restart|reload|status>\n";
        return finish();
      }
      if (args.includes("configtest") || args.includes("-t")) {
        let bad = false;
        for (const [fp, f] of Object.entries(st.files)) {
          if (!fp.startsWith("/etc/apache2/sites-available/") && !fp.startsWith("/etc/apache2/sites-enabled/")) continue;
          if (
            f.content.includes("BROKEN_DIRECTIVE") ||
            f.content.includes("LEGACY_DRIFT_") ||
            f.content.includes("legacy-") ||
            f.content.includes("old_apache_directive") ||
            f.content.includes("deprecated_vhost_opt") ||
            f.content.includes("SSLProtocol TLSv1 SSLv3")
          ) {
            stderr += `AH00526: Syntax/config error in ${fp}\n`;
            bad = true;
          }
        }
        if (bad) { exitCode = 1; return finish(); }
        stderr = "Syntax OK\n";
        return finish();
      }
      if (args.includes("-S")) {
        const lines = Object.entries(st.files)
          .filter(([fp]) => fp.startsWith("/etc/apache2/"))
          .flatMap(([fp, f]) => f.content.split("\n").filter((ln) => ln.trim().startsWith("ServerName ")).map((ln) => `  *:80 ${ln.trim().slice(11)} (${fp})`));
        stdout = "VirtualHost configuration:\n" + (lines.length ? lines.join("\n") : "  (none)") + "\n";
        return finish();
      }
      stdout = "Apache HTTP Server ok\n";
      return finish();
    }
    case "nginx": {
      if (args.includes("-t") || args.includes("-T")) {
        let bad = false;
        for (const [fp, f] of Object.entries(st.files)) {
          if (!fp.startsWith("/etc/nginx/")) continue;
          if (
            f.content.includes("BROKEN_DIRECTIVE") ||
            f.content.includes("LEGACY_DRIFT_") ||
            f.content.includes("deprecated_mw_val") ||
            f.content.includes("old_invalid_host")
          ) {
            stderr += `nginx: [emerg] invalid/drifted directive in ${fp}\n`;
            bad = true;
          }
        }
        if (bad) { exitCode = 1; return finish(); }
        stderr = "nginx: the configuration file /etc/nginx/nginx.conf syntax is ok\nnginx: configuration file /etc/nginx/nginx.conf test is successful\n";
        return finish();
      }
      stdout = "nginx version: nginx/1.24.0 (Ubuntu)\n";
      return finish();
    }
    case "catalina.sh": {
      if (args.includes("configtest")) {
        const bad = Object.entries(st.files).filter(([fp, f]) => fp.startsWith("/opt/tomcat") && (f.content.includes("LEGACY_DRIFT_") || f.content.includes('port="19999"') || f.content.includes("old_tomcat_opt") || f.content.includes("deprecated_catalina_opt")));
        if (bad.length > 0) { stderr = `SEVERE: Invalid server.xml in ${bad[0][0]}\n`; exitCode = 1; return finish(); }
        stdout = "Tomcat server.xml configtest: OK\n";
        return finish();
      }
      stdout = "Using CATALINA_BASE: /opt/tomcat\n";
      return finish();
    }
    case "haproxy": {
      if (args.includes("-c")) {
        const fIdx = args.indexOf("-f");
        const fp = fIdx >= 0 ? resolvePath(st.cwd, args[fIdx + 1]) : "";
        const f = st.files[fp];
        if (!f || f.content.includes("LEGACY_DRIFT_") || f.content.includes("19999") || f.content.includes("deprecated_mw_val")) {
          stderr = `[ALERT] parsing [${fp}]: invalid directive or missing file\n`;
          exitCode = 1;
          return finish();
        }
        stdout = `Configuration file ${fp} is valid\n`;
        return finish();
      }
      stdout = "HAProxy version 2.8.5\n";
      return finish();
    }
    case "kubectl": {
      if (args[0] === "get") {
        const rows = Object.entries(st.files)
          .filter(([fp]) => fp.startsWith("/opt/k8s-fix/") || fp.startsWith("/opt/k8s/"))
          .map(([fp, f]) => {
            let status = "Running", ready = "1/1";
            if (f.content.includes("broken_cmd")) { status = "CrashLoopBackOff"; ready = "0/1"; }
            else if (f.content.includes("does-not-exist")) { status = "ImagePullBackOff"; ready = "0/1"; }
            else if (f.content.includes("16Mi")) { status = "OOMKilled"; ready = "0/1"; }
            else if (f.content.includes("wrong-label")) { status = "NoEndpoints"; ready = "0/0"; }
            else if (f.content.includes("privileged: true")) { status = "Blocked(PSA)"; ready = "0/1"; }
            const nameMatch = f.content.match(/^  name:\s*(\S+)/m);
            const nsMatch = f.content.match(/namespace:\s*(\S+)/);
            return `${(nsMatch?.[1] || "prod").padEnd(10)} ${(nameMatch?.[1] || fp.split("/").pop()!).padEnd(22)} ${ready.padEnd(6)} ${status}`;
          });
        stdout = "NAMESPACE  NAME                   READY  STATUS\n" + (rows.length ? rows.join("\n") : "default    demo-pod               1/1    Running") + "\n";
        return finish();
      }
      stdout = "kubectl controls the Kubernetes cluster manager.\n";
      return finish();
    }
    case "ansible-playbook": {
      if (args.includes("--help") || args.includes("-h")) {
        stdout = "usage: ansible-playbook [--syntax-check] [--check] [-i inventory] playbook.yml\n";
        return finish();
      }
      const pb = args.filter((a) => !a.startsWith("-") && (a.endsWith(".yml") || a.endsWith(".yaml"))).pop();
      const fp = pb ? resolvePath(st.cwd, pb) : "";
      const f = st.files[fp];
      if (!f) { stderr = `ERROR! playbook ${pb || ""} not found\n`; exitCode = 1; return finish(); }
      if (
        f.content.includes("LEGACY_DRIFT_") ||
        f.content.includes("LEGACY_RESOURCE_") ||
        f.content.includes("deprecated_pkg") ||
        f.content.includes("unmanaged_role") ||
        f.content.includes("ansible_deprecated_mod")
      ) {
        stderr = `ERROR! Unresolved drift placeholder in ${fp}\n`;
        exitCode = 4;
        return finish();
      }
      if (args.includes("--syntax-check")) { stdout = `\nplaybook: ${fp}\n`; return finish(); }
      const checkMode = args.includes("--check") || args.includes("-C");
      const msgMatch = f.content.match(/Applying\s+([a-z0-9_-]+)/i);
      const pkg = msgMatch?.[1];
      if (pkg && !checkMode) st.packages[pkg] = { version: st.packages[pkg]?.version || "latest", installed: true };
      stdout = `PLAY [${fp.split("/").pop()}] ****\nTASK [Gathering Facts] ok: [localhost]\nTASK [Apply tasks] ${checkMode ? "changed (check mode)" : "changed"}\nPLAY RECAP: localhost ok=2 changed=1 failed=0\n`;
      return finish();
    }
    case "terraform": {
      const sub = args[0] || "--help";
      if (sub === "--help" || sub === "-h" || sub === "help") {
        stdout = "Usage: terraform <init|validate|plan|apply|state list|version>\n";
        return finish();
      }
      if (sub === "version" || sub === "-version") { stdout = "Terraform v1.10.3\non linux_wasm32\n"; return finish(); }
      const tfs = Object.entries(st.files).filter(([fp]) => fp.startsWith(st.cwd === "/" ? "/" : st.cwd + "/") && fp.endsWith(".tf"));
      if (sub === "init") { stdout = "Terraform has been successfully initialized!\n"; return finish(); }
      if (
        tfs.some(
          ([, f]) =>
            f.content.includes("LEGACY_RESOURCE_") ||
            f.content.includes("LEGACY_DRIFT_") ||
            f.content.includes("deprecated_tf_block") ||
            f.content.includes('"deprecated_old"') ||
            f.content.includes('"deprecated_var"') ||
            f.content.includes('"deprecated_mod"')
        )
      ) {
        stderr = "Error: unresolved placeholder/drifted block in .tf configuration\n";
        exitCode = 1;
        return finish();
      }
      const resNames = tfs.flatMap(([, f]) => Array.from(f.content.matchAll(/resource\s+"([^"]+)"\s+"([^"]+)"/g)).map((m) => `${m[1]}.${m[2]}`));
      if (sub === "validate") { stdout = "Success! The configuration is valid.\n"; return finish(); }
      if (sub === "plan") { stdout = resNames.map((r) => `  + ${r}`).join("\n") + `\nPlan: ${resNames.length} to add, 0 to change, 0 to destroy.\n`; return finish(); }
      if (sub === "apply") {
        st.files[resolvePath(st.cwd, "terraform.tfstate")] = { content: JSON.stringify({ version: 4, resources: resNames }, null, 2) + "\n", mode: 0o600, owner: "root", group: "root" };
        stdout = `Apply complete! Resources: ${resNames.length} added, 0 changed, 0 destroyed.\n`;
        return finish();
      }
      if (sub === "state") { stdout = (resNames.length ? resNames.join("\n") : "(no resources)") + "\n"; return finish(); }
      return finish();
    }
    case "docker":
    case "podman": {
      const cli = cmd;
      const containers = ensureContainers(st);
      const sub = args[0] || "--help";
      if (sub === "--help" || sub === "-h" || sub === "help") {
        stdout = [
          `Usage: ${cli} [OPTIONS] COMMAND`,
          "Commands:",
          "  status      Show daemon & container summary",
          "  info        Display system-wide information",
          "  version     Show client and server version",
          "  ps [-a]     List containers",
          "  images      List images",
          "  run         Create and start a container (-d, --name, -p)",
          "  start|stop|restart|rm <name|id>",
          "  logs|inspect <name|id>",
          "  network ls  List networks",
          "  volume ls   List volumes",
          "  compose     Compose preview (ps|version|config)",
        ].join("\n") + "\n";
        return finish();
      }
      if (sub === "version" || sub === "--version" || sub === "-v") {
        stdout = cli === "podman"
          ? "podman version 5.0.3 (linux/wasm32 preview)\n"
          : "Docker version 27.3.1, build ce12230 (browser-wasm runtime)\n";
        return finish();
      }
      if (sub === "status" || sub === "info") {
        const running = containers.filter((c) => c.running).length;
        const unit = st.units["docker.service"];
        const active = unit?.active || "active";
        stdout = [
          `${cli === "podman" ? "Podman" : "Docker"} Engine: ${active} (${unit?.enabled ? "enabled" : "disabled"}) — browser-wasm preview`,
          ` Containers: ${containers.length} (${running} running, ${containers.length - running} stopped)`,
          " Images: 4",
          " Storage Driver: overlay2",
          " Server Version: 27.3.1 (simulated in-browser; real daemon available via local install)",
          ` Operating System: Ubuntu 24.04.2 LTS (Browser WASM)`,
          ` CPUs: 2  Total Memory: 4GiB`,
        ].join("\n") + "\n";
        return finish();
      }
      if (sub === "ps" || (sub === "container" && (args[1] === "ls" || args[1] === "list"))) {
        const showAll = args.includes("-a") || args.includes("--all");
        const list = showAll ? containers : containers.filter((c) => c.running);
        const hdr = "CONTAINER ID   IMAGE                        STATUS                   PORTS                    NAMES";
        const rows = list.map((c) => `${c.id.padEnd(14)} ${c.image.padEnd(28)} ${c.status.padEnd(24)} ${(c.ports || "-").padEnd(24)} ${c.name}`);
        stdout = [hdr, ...rows].join("\n") + "\n";
        return finish();
      }
      if (sub === "images" || (sub === "image" && args[1] === "ls")) {
        stdout = [
          "REPOSITORY           TAG          IMAGE ID       SIZE",
          "nginx                1.25-alpine  4f38a1c9d011   42.8MB",
          "prom/node-exporter   v1.8.2       8b712e4a9c02   24.1MB",
          "redis                7-alpine     2d90f3b1e745   39.4MB",
          "ubuntu               24.04        e341b6c88a90   78.1MB",
        ].join("\n") + "\n";
        return finish();
      }
      if (sub === "run") {
        let name = "";
        let ports = "";
        let image = "";
        for (let i = 1; i < args.length; i++) {
          const a = args[i];
          if (a === "--name" && args[i + 1]) name = args[++i];
          else if ((a === "-p" || a === "--publish") && args[i + 1]) ports = `0.0.0.0:${args[++i].replace(":", "->")}/tcp`;
          else if (a === "-d" || a === "--rm" || a === "-it" || a === "-i" || a === "-t") continue;
          else if (!a.startsWith("-")) { image = a; break; }
        }
        if (!image) { stderr = `${cli} run: requires at least 1 argument (image)\n`; exitCode = 1; return finish(); }
        const id = Math.floor(Math.random() * 0xffffffffffff).toString(16).padStart(12, "0");
        const cname = name || `${image.split(":")[0].split("/").pop()}-${id.slice(0, 4)}`;
        containers.push({ id, name: cname, image, status: "Up 1 second", running: true, ports });
        stdout = id + "\n";
        return finish();
      }
      if (sub === "stop" || sub === "start" || sub === "restart" || sub === "rm") {
        const tgt = args.find((a, i) => i > 0 && !a.startsWith("-")) || "";
        const idx = containers.findIndex((c) => c.name === tgt || c.id.startsWith(tgt));
        if (!tgt || idx < 0) { stderr = `Error response from daemon: No such container: ${tgt}\n`; exitCode = 1; return finish(); }
        if (sub === "rm") {
          containers.splice(idx, 1);
          stdout = tgt + "\n";
        } else if (sub === "stop") {
          containers[idx].running = false;
          containers[idx].status = "Exited (0) just now";
          stdout = tgt + "\n";
        } else {
          containers[idx].running = true;
          containers[idx].status = "Up 1 second";
          stdout = tgt + "\n";
        }
        return finish();
      }
      if (sub === "logs") {
        const tgt = args.find((a, i) => i > 0 && !a.startsWith("-")) || "";
        const c = containers.find((x) => x.name === tgt || x.id.startsWith(tgt));
        if (!c) { stderr = `Error response from daemon: No such container: ${tgt}\n`; exitCode = 1; return finish(); }
        stdout = `[${new Date().toISOString()}] ${c.name} (${c.image}) started\n[${new Date().toISOString()}] ready to accept connections${c.ports ? ` on ${c.ports}` : ""}\n`;
        return finish();
      }
      if (sub === "inspect") {
        const tgt = args.find((a, i) => i > 0 && !a.startsWith("-")) || "";
        const c = containers.find((x) => x.name === tgt || x.id.startsWith(tgt));
        if (!c) { stderr = `Error: No such object: ${tgt}\n`; exitCode = 1; return finish(); }
        stdout = JSON.stringify([{ Id: c.id, Name: "/" + c.name, Image: c.image, State: { Status: c.running ? "running" : "exited", Running: c.running }, Ports: c.ports }], null, 2) + "\n";
        return finish();
      }
      if (sub === "network") {
        stdout = "NETWORK ID     NAME      DRIVER    SCOPE\n1a2b3c4d5e6f   bridge    bridge    local\n7f8e9d0c1b2a   host      host      local\n3c4d5e6f7a8b   none      null      local\n";
        return finish();
      }
      if (sub === "volume") {
        stdout = "DRIVER    VOLUME NAME\nlocal     pgdata\nlocal     prometheus_data\n";
        return finish();
      }
      if (sub === "compose") {
        const csub = args[1] || "ps";
        if (csub === "version") stdout = "Docker Compose version v2.29.7\n";
        else if (csub === "config") stdout = "services: {}\n";
        else stdout = containers.filter((c) => c.running).map((c) => `${c.name}\t${c.image}\t${c.status}\t${c.ports}`).join("\n") + "\n";
        return finish();
      }
      stdout = `${cli}: subcommand '${sub}' simulated in browser-wasm (run '${cli} --help' for supported commands)\n`;
      return finish();
    }
    case "ps": {
      const rows = [
        "USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND",
        "root           1  0.0  0.2 169420 11200 ?        Ss   08:00   0:02 /sbin/init",
        "root         745  0.0  0.1  10400  3200 ?        Ss   08:00   0:00 /usr/sbin/cron -f",
        "root         812  0.0  0.2  15420  8900 ?        Ss   08:00   0:01 sshd: /usr/sbin/sshd -D",
        "www-data    1124  0.1  0.3  52100 14200 ?        S    08:00   0:03 nginx: worker process",
        "www-data    1180  0.0  0.4 185400 18400 ?        Sl   08:00   0:02 /usr/sbin/apache2 -k start",
        "root        1301  0.2  1.1 924000 48200 ?        Ssl  08:00   0:08 /usr/bin/dockerd",
        "postgres    1450  0.1  0.8 214000 34100 ?        Ss   08:00   0:04 /usr/lib/postgresql/16/bin/postgres",
        "root        2048  0.0  0.1  12040  4800 pts/0    Ss   now     0:00 -bash",
      ];
      stdout = rows.join("\n") + "\n";
      return finish();
    }
    case "df":
      stdout = [
        "Filesystem      Size  Used Avail Use% Mounted on",
        "/dev/vda1        40G  4.2G   34G  11% /",
        "tmpfs           2.0G     0  2.0G   0% /dev/shm",
        "/dev/vda15      511M  6.1M  505M   2% /boot/efi",
      ].join("\n") + "\n";
      return finish();
    case "free":
      stdout = args.includes("-m")
        ? "               total        used        free      shared  buff/cache   available\nMem:            4096         684        2412          32        1000        3380\nSwap:           1024           0        1024\n"
        : "               total        used        free      shared  buff/cache   available\nMem:           4.0Gi       684Mi       2.4Gi        32Mi       1.0Gi       3.3Gi\nSwap:          1.0Gi          0B       1.0Gi\n";
      return finish();
    case "uptime":
      stdout = ` ${new Date().toISOString().slice(11, 19)} up  3:14,  1 user,  load average: 0.12, 0.08, 0.04\n`;
      return finish();
    case "nproc":
      stdout = "2\n";
      return finish();
    case "lscpu":
      stdout = [
        "Architecture:             wasm32",
        "CPU(s):                   2",
        "Model name:               linux-forge Browser Virtual CPU",
        "Thread(s) per core:       1",
        "Core(s) per socket:       2",
      ].join("\n") + "\n";
      return finish();
    case "lsblk":
      stdout = [
        "NAME    MAJ:MIN RM  SIZE RO TYPE MOUNTPOINTS",
        "vda     252:0    0   40G  0 disk",
        "├─vda1  252:1    0 39.5G  0 part /",
        "└─vda15 252:15   0  511M  0 part /boot/efi",
      ].join("\n") + "\n";
      return finish();
    case "ss": {
      const rows = [
        "Netid State  Recv-Q Send-Q Local Address:Port  Peer Address:Port Process",
        'tcp   LISTEN 0      128          0.0.0.0:22         0.0.0.0:*    users:(("sshd",pid=812,fd=3))',
        'tcp   LISTEN 0      511          0.0.0.0:80         0.0.0.0:*    users:(("nginx",pid=1124,fd=6))',
        'tcp   LISTEN 0      128        127.0.0.1:5432       0.0.0.0:*    users:(("postgres",pid=1450,fd=5))',
        'tcp   LISTEN 0      4096         0.0.0.0:8080       0.0.0.0:*    users:(("docker-proxy",pid=1355,fd=4))',
        'tcp   LISTEN 0      4096         0.0.0.0:9100       0.0.0.0:*    users:(("node_exporter",pid=1380,fd=4))',
      ];
      stdout = rows.join("\n") + "\n";
      return finish();
    }
    case "ip": {
      const sub = args[0] || "addr";
      if (sub === "r" || sub === "route") {
        stdout = "default via 10.20.30.1 dev eth0 proto dhcp metric 100\n10.20.30.0/24 dev eth0 proto kernel scope link src 10.20.30.10\n";
      } else if (sub === "link") {
        stdout = "1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN\n2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP\n";
      } else {
        stdout = [
          "1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 state UNKNOWN",
          "    inet 127.0.0.1/8 scope host lo",
          "2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 state UP",
          "    inet 10.20.30.10/24 brd 10.20.30.255 scope global eth0",
        ].join("\n") + "\n";
      }
      return finish();
    }
    case "ping": {
      const cIdx = args.indexOf("-c");
      const count = cIdx >= 0 ? Math.min(Math.max(parseInt(args[cIdx + 1], 10) || 1, 1), 5) : 3;
      const host = args.find((a, i) => !a.startsWith("-") && args[i - 1] !== "-c") || "127.0.0.1";
      const ip = host === "localhost" || host === "127.0.0.1" ? "127.0.0.1" : "10.20.30.25";
      const lines = [`PING ${host} (${ip}) 56(84) bytes of data.`];
      for (let i = 1; i <= count; i++) lines.push(`64 bytes from ${ip}: icmp_seq=${i} ttl=64 time=0.4${i} ms`);
      lines.push(`\n--- ${host} ping statistics ---`, `${count} packets transmitted, ${count} received, 0% packet loss`);
      stdout = lines.join("\n") + "\n";
      return finish();
    }
    case "dig":
    case "nslookup": {
      const host = args.find((a) => !a.startsWith("-") && !a.startsWith("@")) || st.hostname;
      const ip = host.includes("localhost") ? "127.0.0.1" : host.includes("db.internal") ? "10.20.30.25" : "10.20.30.10";
      stdout = cmd === "dig"
        ? `;; ANSWER SECTION:\n${host}.\t\t300\tIN\tA\t${ip}\n`
        : `Server:\t\t127.0.0.53\nAddress:\t127.0.0.53#53\n\nName:\t${host}\nAddress: ${ip}\n`;
      return finish();
    }
    case "curl": {
      const headOnly = args.includes("-I") || args.includes("--head");
      let writeOut = "";
      let outFile = "";
      let url = "";
      for (let i = 0; i < args.length; i++) {
        const a = args[i];
        if ((a === "-w" || a === "--write-out") && i + 1 < args.length) { writeOut = args[++i]; continue; }
        if (a.startsWith("-w=")) { writeOut = a.slice(3); continue; }
        if ((a === "-o" || a === "--output") && i + 1 < args.length) { outFile = args[++i]; continue; }
        if (a.startsWith("-o=")) { outFile = a.slice(3); continue; }
        if (a.startsWith("-")) continue;
        if (a.startsWith("http://") || a.startsWith("https://") || !url) url = a;
      }
      if (!url) { stderr = "curl: try 'curl --help' for more information\n"; exitCode = 2; return finish(); }
      const isLocal = url.includes("localhost") || url.includes("127.0.0.1") || url.includes(".internal");
      const status = isLocal ? "200" : "000";
      const body = isLocal ? "<!doctype html><html><body><h1>linux-forge OK</h1></body></html>\n" : "";
      if (!outFile) {
        stdout = headOnly
          ? `HTTP/1.1 ${status} ${isLocal ? "OK" : "ERROR"}\nServer: nginx/1.24.0 (Ubuntu)\nContent-Type: text/html; charset=utf-8\nContent-Length: ${body.length}\n\n`
          : (isLocal ? body : `[WASM preview] External fetch disabled in browser sandbox for ${url}\n`);
      }
      if (writeOut) stdout += writeOut.replace(/%\{http_code\}/g, status);
      if (!isLocal) exitCode = 6;
      return finish();
    }
    case "journalctl": {
      const uIdx = args.indexOf("-u");
      const unit = uIdx >= 0 ? args[uIdx + 1] : "";
      const nIdx = args.indexOf("-n");
      const limit = nIdx >= 0 ? parseInt(args[nIdx + 1], 10) || 15 : 15;
      const entries = [
        `${new Date().toISOString().slice(0, 19)} ${st.hostname} systemd[1]: Started OpenBSD Secure Shell server.`,
        `${new Date().toISOString().slice(0, 19)} ${st.hostname} systemd[1]: Started A high performance web server and reverse proxy server.`,
        `${new Date().toISOString().slice(0, 19)} ${st.hostname} systemd[1]: Started Docker Application Container Engine.`,
        ...st.audit.slice(-limit).map((a) => `${a.time} ${st.hostname} shell: ${a.command} (exit=${a.exitCode})`),
      ];
      const filtered = unit ? entries.filter((e) => e.toLowerCase().includes(unit.replace(".service", "").toLowerCase())) : entries;
      stdout = (filtered.length ? filtered.slice(-limit).join("\n") : "-- No entries --") + "\n";
      return finish();
    }
    case "crontab": {
      if (args.includes("-l")) stdout = "# m h  dom mon dow   command\n0 2 * * * /usr/local/bin/backup.sh\n";
      else if (args.includes("-r")) stdout = "";
      else stdout = "crontab: interactive editor unavailable in browser preview; edit files in /etc/cron.d/\n";
      return finish();
    }
    case "visudo": {
      const fIdx = args.indexOf("-f");
      const fp = fIdx >= 0 ? resolvePath(st.cwd, args[fIdx + 1]) : "/etc/sudoers";
      stdout = `${fp}: parsed OK\n`;
      return finish();
    }
    case "service": {
      const svc = args[0] || "";
      const act = args[1] || "status";
      return execSingle(st, `systemctl ${act} ${svc}`, stdin);
    }
    case "hostnamectl":
      stdout = ` Static hostname: ${st.hostname}\nOperating System: Ubuntu 24.04.2 LTS (Browser WASM)\n          Kernel: Linux 6.8.0-wasm\n    Architecture: wasm32\n`;
      return finish();
    case "timedatectl":
      stdout = `               Local time: ${new Date().toUTCString()}\n           Universal time: ${new Date().toUTCString()}\n                Time zone: UTC (UTC, +0000)\nSystem clock synchronized: yes\n              NTP service: active\n`;
      return finish();
    case "lsb_release":
      stdout = args.includes("-sc") ? "noble\n" : "Distributor ID:\tUbuntu\nDescription:\tUbuntu 24.04.2 LTS (Browser WASM)\nRelease:\t24.04\nCodename:\tnoble\n";
      return finish();
    case "wc": {
      const fileArg = args.find((a) => !a.startsWith("-"));
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content : stdin;
      if (text === undefined) { stderr = `wc: ${fileArg}: No such file or directory\n`; exitCode = 1; return finish(); }
      const l = countLines(text);
      const w = text.trim() ? text.trim().split(/\s+/).length : 0;
      const b = text.length;
      if (args.includes("-l")) stdout = `${l}${fileArg ? " " + fileArg : ""}\n`;
      else if (args.includes("-w")) stdout = `${w}${fileArg ? " " + fileArg : ""}\n`;
      else if (args.includes("-c")) stdout = `${b}${fileArg ? " " + fileArg : ""}\n`;
      else stdout = `${l} ${w} ${b}${fileArg ? " " + fileArg : ""}\n`;
      return finish();
    }
    case "cut": {
      const dIdx = args.indexOf("-d");
      const delim = dIdx >= 0 ? args[dIdx + 1] : "\t";
      const fIdx = args.indexOf("-f");
      const col = fIdx >= 0 ? parseInt(args[fIdx + 1], 10) || 1 : 1;
      const fileArg = args.find((a, i) => !a.startsWith("-") && args[i - 1] !== "-d" && args[i - 1] !== "-f");
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      stdout = text.replace(/\n$/, "").split("\n").map((ln) => ln.split(delim)[col - 1] ?? "").join("\n") + "\n";
      return finish();
    }
    case "sort": {
      const fileArg = args.find((a) => !a.startsWith("-"));
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      let lines = text.replace(/\n$/, "").split("\n").filter((x) => x !== "");
      if (args.includes("-n")) lines.sort((a, b) => (parseFloat(a) || 0) - (parseFloat(b) || 0));
      else lines.sort((a, b) => a.localeCompare(b));
      if (args.includes("-r")) lines.reverse();
      if (args.includes("-u")) lines = Array.from(new Set(lines));
      stdout = lines.join("\n") + (lines.length ? "\n" : "");
      return finish();
    }
    case "uniq": {
      const fileArg = args.find((a) => !a.startsWith("-"));
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      const lines = text.replace(/\n$/, "").split("\n").filter((x) => x !== "");
      const showCount = args.includes("-c");
      const out: string[] = [];
      let prev = "", cnt = 0;
      for (const ln of lines) {
        if (ln === prev) cnt++;
        else {
          if (cnt > 0) out.push(showCount ? `${String(cnt).padStart(7, " ")} ${prev}` : prev);
          prev = ln; cnt = 1;
        }
      }
      if (cnt > 0) out.push(showCount ? `${String(cnt).padStart(7, " ")} ${prev}` : prev);
      stdout = out.join("\n") + (out.length ? "\n" : "");
      return finish();
    }
    case "tr": {
      const del = args.includes("-d");
      const pos = args.filter((a) => !a.startsWith("-"));
      let out = stdin;
      if (del && pos[0]) {
        for (const ch of pos[0]) out = out.split(ch).join("");
      } else if (pos[0] && pos[1]) {
        for (let i = 0; i < pos[0].length; i++) {
          out = out.split(pos[0][i]).join(pos[1][i] ?? pos[1][pos[1].length - 1]);
        }
      }
      stdout = out;
      return finish();
    }
    case "awk": {
      const fIdx = args.indexOf("-F");
      const sep = fIdx >= 0 ? args[fIdx + 1] : null;
      const prog = args.find((a, i) => !a.startsWith("-") && args[i - 1] !== "-F") || "{print $0}";
      const fileArg = args.find((a, i) => !a.startsWith("-") && args[i - 1] !== "-F" && a !== prog);
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      const colMatches = Array.from(prog.matchAll(/\$(\d+)/g)).map((m) => parseInt(m[1], 10));
      stdout = text.replace(/\n$/, "").split("\n").map((ln) => {
        if (!colMatches.length || colMatches.includes(0)) return ln;
        const parts = sep ? ln.split(sep) : ln.trim().split(/\s+/);
        return colMatches.map((c) => parts[c - 1] ?? "").join(" ");
      }).join("\n") + "\n";
      return finish();
    }
    case "tee": {
      const append = args.includes("-a");
      const fileArg = args.find((a) => !a.startsWith("-"));
      if (fileArg) {
        const fp = resolvePath(st.cwd, fileArg);
        ensureDir(st, parentOf(fp));
        const prev = append && st.files[fp] ? st.files[fp].content : "";
        st.files[fp] = { content: prev + stdin, mode: st.files[fp]?.mode ?? 0o644, owner: "root", group: "root" };
      }
      stdout = stdin;
      return finish();
    }
    case "tar": {
      const flags = args[0] || "";
      if (flags.includes("t")) stdout = "etc/\netc/hosts\nopt/app/config.yaml\n";
      else if (flags.includes("c")) {
        const archive = args[1] || "archive.tar.gz";
        const fp = resolvePath(st.cwd, archive);
        ensureDir(st, parentOf(fp));
        st.files[fp] = { content: `[tar archive created for ${args.slice(2).join(" ")}]\n`, mode: 0o644, owner: "root", group: "root" };
      } else if (flags.includes("x")) stdout = "";
      else stdout = "tar: usage: tar -czf archive.tar.gz <paths> | tar -tf archive.tar.gz | tar -xzf archive.tar.gz\n";
      return finish();
    }
    case "openssl": {
      const sub = args[0] || "version";
      if (sub === "version") stdout = "OpenSSL 3.0.13 30 Jan 2024 (Library: OpenSSL 3.0.13)\n";
      else if (sub === "rand") {
        const bytes = Math.min(parseInt(args[args.length - 1], 10) || 16, 64);
        const raw = Array.from({ length: bytes }, () => Math.floor(Math.random() * 256).toString(16).padStart(2, "0")).join("");
        stdout = (args.includes("-base64") ? btoa(raw.slice(0, bytes)) : raw) + "\n";
      } else if (sub === "x509") {
        stdout = "notBefore=Jan  1 00:00:00 2026 GMT\nnotAfter=Dec 31 23:59:59 2027 GMT\nsubject=CN = linux-forge.local\n";
      } else {
        stdout = `openssl ${sub}: completed in browser preview\n`;
      }
      return finish();
    }
    case "env": {
      const env = ensureEnv(st);
      stdout = Object.entries({ ...env, HOSTNAME: st.hostname, PWD: st.cwd }).map(([k, v]) => `${k}=${v}`).join("\n") + "\n";
      return finish();
    }
    case "export": {
      const env = ensureEnv(st);
      for (const a of args) {
        const eq = a.indexOf("=");
        if (eq > 0) env[a.slice(0, eq)] = a.slice(eq + 1);
      }
      return finish();
    }
    case "setfacl":
      stdout = "";
      return finish();
    case "getfacl": {
      const fp = resolvePath(st.cwd, args.find((a) => !a.startsWith("-")) || "");
      const f = st.files[fp];
      stdout = f
        ? `# file: ${fp.replace(/^\//, "")}\n# owner: ${f.owner}\n# group: ${f.group}\nuser::rw-\ngroup::r--\nother::r--\n`
        : `getfacl: ${fp}: No such file or directory\n`;
      if (!f) exitCode = 1;
      return finish();
    }
    case "chattr":
      return finish();
    case "lsattr": {
      const target = args.find((a) => !a.startsWith("-")) || st.cwd;
      stdout = `--------------e------- ${target}\n`;
      return finish();
    }
    case "jq": {
      const filter = args.find((a) => a.startsWith(".")) || ".";
      const fileArg = args.find((a) => !a.startsWith("-") && a !== filter);
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      try {
        const doc = JSON.parse(text);
        if (filter === ".") {
          stdout = JSON.stringify(doc, null, 2) + "\n";
        } else {
          const r = lookupJsonPath(doc, filter.replace(/^\./, ""));
          if (!r.found) stdout = "null\n";
          else if (typeof r.value === "string") stdout = (args.includes("-r") ? r.value : JSON.stringify(r.value)) + "\n";
          else stdout = JSON.stringify(r.value, null, 2) + "\n";
        }
      } catch {
        stderr = "parse error: Invalid JSON\n";
        exitCode = 4;
      }
      return finish();
    }
    case "yq": {
      const filter = args.find((a) => a.startsWith(".")) || ".";
      const fileArg = args.find((a) => !a.startsWith("-") && a !== filter);
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      if (filter === ".") {
        stdout = text;
      } else {
        const r = lookupYaml(text, filter.replace(/^\./, ""));
        stdout = (r.found ? r.value : "null") + "\n";
      }
      return finish();
    }
    case "diff": {
      const pos = args.filter((a) => !a.startsWith("-"));
      if (pos.length < 2) { stderr = "diff: missing operand\n"; exitCode = 2; return finish(); }
      const a = st.files[resolvePath(st.cwd, pos[0])]?.content;
      const b = st.files[resolvePath(st.cwd, pos[1])]?.content;
      if (a === undefined || b === undefined) { stderr = "diff: No such file or directory\n"; exitCode = 2; return finish(); }
      if (a === b) return finish();
      const la = a.replace(/\n$/, "").split("\n");
      const lb = b.replace(/\n$/, "").split("\n");
      const out = [`--- ${pos[0]}`, `+++ ${pos[1]}`];
      const n = Math.max(la.length, lb.length);
      for (let i = 0; i < n; i++) {
        if (la[i] === lb[i]) out.push(` ${la[i] ?? ""}`);
        else {
          if (i < la.length) out.push(`-${la[i]}`);
          if (i < lb.length) out.push(`+${lb[i]}`);
        }
      }
      stdout = out.join("\n") + "\n";
      exitCode = 1;
      return finish();
    }
    case "base64": {
      const fileArg = args.find((a) => !a.startsWith("-"));
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      try {
        stdout = args.includes("-d") || args.includes("--decode") ? atob(text.trim()) : btoa(text) + "\n";
      } catch {
        stderr = "base64: invalid input\n";
        exitCode = 1;
      }
      return finish();
    }
    case "sha256sum":
    case "md5sum": {
      const fileArg = args.find((a) => !a.startsWith("-"));
      const text = fileArg ? st.files[resolvePath(st.cwd, fileArg)]?.content ?? "" : stdin;
      const digest = cmd === "md5sum" ? md5Hex(text) : sha256Hex(text);
      stdout = `${digest}  ${fileArg || "-"}\n`;
      return finish();
    }
    case "file": {
      const p = resolvePath(st.cwd, args.find((a) => !a.startsWith("-")) || "");
      const f = st.files[p];
      if (!f) { stdout = `${p}: cannot open (No such file or directory)\n`; return finish(); }
      const kind = f.content.startsWith("#!") ? "Bourne-Again shell script" : f.content.trim().startsWith("{") ? "JSON data" : f.content.includes("<?xml") ? "XML document" : "ASCII text";
      stdout = `${p}: ${kind}\n`;
      return finish();
    }
    case "xargs": {
      const subCmd = args.filter((a) => !a.startsWith("-")).join(" ") || "echo";
      const items = stdin.trim().split(/\s+/).filter(Boolean).join(" ");
      return execSingle(st, `${subCmd} ${items}`.trim(), "");
    }
    case "history":
      stdout = st.history.map((h, i) => `  ${i + 1}  ${h}`).join("\n") + "\n";
      return finish();
    case "exit":
      stdout = "Session stays active in browser.\n";
      return finish();
    default: {
      const p = st.packages[cmd];
      if (p?.installed) {
        if (cmd === "tmux" && (args.includes("-V") || args.includes("--version"))) stdout = `tmux ${p.version.split("-")[0]}\n`;
        else stdout = `${cmd} ${p.version.split("-")[0]} (installed)\n`;
        return finish();
      }
      stderr = `bash: ${cmd}: command not found\n`;
      exitCode = 127;
      return finish();
    }
  }
}

export function execWasmScript(input: string, record = true): { stdout: string; stderr: string; exitCode: number; clear?: boolean } {
  const st = getVState();
  const lines = input.replace(/\r\n/g, "\n").split("\n");
  let stdout = "";
  let stderr = "";
  let exitCode = 0;
  let clear = false;

  for (let i = 0; i < lines.length; i++) {
    const raw = lines[i];
    const trim = raw.trim();
    if (!trim || trim.startsWith("#")) continue;

    // Handle heredoc: cat <<'EOF' > /path
    const hd = raw.match(/^(.*?)<<-?\s*['"]?([A-Za-z0-9_]+)['"]?\s*(>>|>)\s*(\S+)\s*$/);
    if (hd) {
      const delim = hd[2];
      const append = hd[3] === ">>";
      const target = resolvePath(st.cwd, hd[4]);
      const body: string[] = [];
      i++;
      while (i < lines.length && lines[i].trim() !== delim) {
        body.push(lines[i]);
        i++;
      }
      ensureDir(st, parentOf(target));
      const prev = append && st.files[target] ? st.files[target].content : "";
      st.files[target] = {
        content: prev + body.join("\n") + "\n",
        mode: st.files[target]?.mode ?? 0o644,
        owner: st.files[target]?.owner ?? "root",
        group: st.files[target]?.group ?? "root",
      };
      continue;
    }

    // Handle && chaining and | pipelines outside quotes
    const parts = splitShell(raw, "&&");
    for (const part of parts) {
      const stages = splitShell(part, "|");
      let pipeData = "";
      let lastRes: { stdout: string; stderr: string; exitCode: number; clear?: boolean } = { stdout: "", stderr: "", exitCode: 0 };
      for (const stage of stages) {
        lastRes = execSingle(st, stage, pipeData);
        pipeData = lastRes.stdout;
        stderr += lastRes.stderr;
        if (lastRes.clear) clear = true;
      }
      stdout += lastRes.stdout;
      exitCode = lastRes.exitCode;
      if (record) recordAudit(st, part, lastRes.exitCode);
      if (lastRes.exitCode !== 0) break;
    }
  }
  if (record && input.trim() && !input.includes("\n")) {
    st.history.push(input.trim());
    if (st.history.length > 100) st.history = st.history.slice(-100);
  }
  saveVState();
  return { stdout, stderr, exitCode, clear };
}

export function applySetupScript(script: string): void {
  if (!script.trim()) return;
  execWasmScript(script, false);
}

export function getWasmOverview(): SystemOverview {
  const st = getVState();
  return {
    hostname: st.hostname,
    distro: "Ubuntu 24.04.2 LTS (Browser WASM)",
    kernel: "6.8.0-wasm",
    uptime: "live",
    users: Object.values(st.users).map((u) => ({ name: u.name, uid: u.uid, gid: u.gid, shell: u.shell, home: u.home, locked: u.locked })),
    groups: Object.values(st.groups),
    units: Object.values(st.units),
    processes: [
      { pid: 1, user: "root", command: "/sbin/init" },
      { pid: 812, user: "root", command: "/usr/sbin/sshd -D", port: 22 },
      { pid: 1124, user: "www-data", command: "/usr/sbin/nginx", port: 80 },
    ],
    ufwEnabled: st.ufwEnabled,
    ufwDefault: st.ufwDefault,
    ufwRules: st.ufwRules,
    disks: [{ name: "vda1", size: "40G", type: "part", fsType: "ext4", mount: "/" }],
    vgs: [],
    lvs: [],
    mounts: [{ source: "/dev/vda1", target: "/", fsType: "ext4", sizeGb: 40, usedGb: 4 }],
    containers: ensureContainers(st).map((c) => ({ name: c.name, image: c.image, status: c.status, running: c.running, ports: c.ports })),
    crontabs: {},
    journal: st.audit.slice(-10).map((a) => ({ time: a.time, unit: "shell", level: a.exitCode === 0 ? "info" : "warning", message: `${a.command} (exit ${a.exitCode})` })),
  };
}

export function listWasmLabFiles(): LabFileInfo[] {
  const st = getVState();
  const roots = ["/opt/", "/etc/apache2/", "/etc/nginx/", "/etc/haproxy/", "/etc/systemd/system/", "/etc/ssh/sshd_config.d/", "/etc/sysctl.d/", "/etc/sudoers.d/", "/etc/audit/rules.d/", "/etc/bind/", "/usr/local/bin/"];
  return Object.entries(st.files)
    .filter(([fp]) => roots.some((r) => fp.startsWith(r)))
    .map(([fp, f]) => ({ path: fp, size: f.content.length, mode: f.mode.toString(8).padStart(4, "0"), lines: countLines(f.content) }))
    .sort((a, b) => a.path.localeCompare(b.path));
}

export function readWasmFile(fp: string): { path: string; lines: number; content: string } | null {
  const st = getVState();
  const clean = resolvePath("/", fp);
  const f = st.files[clean];
  if (!f) return null;
  return { path: clean, lines: countLines(f.content), content: f.content };
}

export function clearWasmAudit(): void {
  const st = getVState();
  st.audit = [];
  saveVState();
}

export function snapshotWasmBaseline(): void {
  const st = getVState();
  const snap: Record<string, string> = {};
  for (const fi of listWasmLabFiles()) {
    if (st.files[fi.path]) snap[fi.path] = st.files[fi.path].content;
  }
  st.baseline = snap;
  saveVState();
}

export function writeWasmFile(fp: string, content: string): { path: string; lines: number } {
  const st = getVState();
  const clean = resolvePath("/", fp);
  ensureDir(st, parentOf(clean));
  const prev = st.files[clean];
  st.files[clean] = {
    content,
    mode: prev?.mode ?? 0o644,
    owner: prev?.owner ?? "root",
    group: prev?.group ?? "root",
    symlink: prev?.symlink,
  };
  saveVState();
  return { path: clean, lines: countLines(content) };
}

export function changedWasmFiles(): { path: string; added: number; removed: number }[] {
  const st = getVState();
  const base = st.baseline || {};
  const out: { path: string; added: number; removed: number }[] = [];
  for (const [p, orig] of Object.entries(base)) {
    const cur = st.files[p]?.content;
    if (cur === undefined || cur === orig) continue;
    const oLines = orig.replace(/\n+$/, "").split("\n");
    const nLines = cur.replace(/\n+$/, "").split("\n");
    let added = 0, removed = 0;
    const n = Math.max(oLines.length, nLines.length);
    for (let i = 0; i < n; i++) {
      if (oLines[i] === nLines[i]) continue;
      if (i < oLines.length) removed++;
      if (i < nLines.length) added++;
    }
    out.push({ path: p, added, removed });
  }
  return out;
}

export function diffWasmFile(fp: string): { path: string; changed: boolean; diff: string } {
  const st = getVState();
  const clean = resolvePath("/", fp);
  const f = st.files[clean];
  if (!f) throw new Error(`${clean}: No such file`);
  const orig = st.baseline?.[clean] ?? f.content;
  if (orig === f.content) {
    return { path: clean, changed: false, diff: `--- a${clean}\n+++ b${clean}\n(no changes from initial staged state)\n` };
  }
  const oLines = orig.replace(/\n+$/, "").split("\n");
  const nLines = f.content.replace(/\n+$/, "").split("\n");
  const maxN = Math.max(oLines.length, nLines.length);
  const out = [`--- a${clean}`, `+++ b${clean}`, `@@ -1,${oLines.length} +1,${nLines.length} @@`];
  for (let i = 0; i < maxN; i++) {
    const hasO = i < oLines.length;
    const hasN = i < nLines.length;
    if (hasO && hasN && oLines[i] === nLines[i]) out.push(` ${oLines[i]}`);
    else {
      if (hasO) out.push(`-${oLines[i]}`);
      if (hasN) out.push(`+${nLines[i]}`);
    }
  }
  return { path: clean, changed: true, diff: out.join("\n") + "\n" };
}

export function getWasmTopology() {
  const st = getVState();
  const up = (u: string) => st.units[u]?.active === "active";
  return {
    profile: "wasm",
    nodes: [
      { id: "lb-01", role: "Load Balancer", tech: "Nginx / HAProxy", port: 80, healthy: up("nginx.service") },
      { id: "web-01", role: "App / Web Server", tech: "Apache / Tomcat", port: 8080, healthy: up("apache2.service") },
      { id: "db-01", role: "Data Tier", tech: "PostgreSQL / Redis", port: 5432, healthy: up("postgresql.service") },
      { id: "ctrl-01", role: "Automation Control", tech: "Ansible / Terraform", port: 22, healthy: up("sshd.service") },
      { id: "ctr-01", role: "Container Engine", tech: "Docker / k3s", port: 2375, healthy: up("docker.service") },
    ],
    edges: [
      { from: "lb-01", to: "web-01", proto: "HTTP/8080", ok: up("nginx.service") && up("apache2.service") },
      { from: "web-01", to: "db-01", proto: "TCP/5432", ok: up("apache2.service") && up("postgresql.service") },
      { from: "ctrl-01", to: "lb-01", proto: "SSH/22", ok: up("sshd.service") },
      { from: "ctrl-01", to: "web-01", proto: "SSH/22", ok: up("sshd.service") },
      { from: "ctrl-01", to: "ctr-01", proto: "API/2375", ok: up("docker.service") },
    ],
  };
}

const WASM_CHAOS: Record<string, { title: string; cmd: string; hint: string; heal: string }> = {
  "nginx-down": { title: "Nginx Reverse Proxy Outage", cmd: "systemctl stop nginx", hint: "Check `systemctl status nginx` and start nginx.", heal: "systemctl start nginx" },
  "apache-down": { title: "Apache Web Tier Crash", cmd: "systemctl stop apache2", hint: "Check `systemctl status apache2` and start apache2.", heal: "systemctl start apache2" },
  "db-down": { title: "PostgreSQL Service Stopped", cmd: "systemctl stop postgresql", hint: "Restore PostgreSQL with `systemctl start postgresql`.", heal: "systemctl start postgresql" },
  "ufw-off": { title: "Firewall Disabled Drift", cmd: "ufw disable", hint: "Re-enable host firewall with `ufw enable`.", heal: "ufw enable" },
  "sysctl-drift": { title: "Kernel Swappiness Regression", cmd: "sysctl -w vm.swappiness=99", hint: "Tune `vm.swappiness` back to `60`.", heal: "sysctl -w vm.swappiness=60" },
};

export function injectWasmChaos(scenario: string) {
  const key = WASM_CHAOS[scenario] ? scenario : "nginx-down";
  const sc = WASM_CHAOS[key];
  execWasmScript(sc.cmd, true);
  return { scenario: key, title: sc.title, hint: sc.hint };
}

export function healWasmChaos() {
  for (const sc of Object.values(WASM_CHAOS)) execWasmScript(sc.heal, false);
  return { ok: true };
}

const WASM_CMDS = [
  "ls", "cd", "pwd", "mkdir", "touch", "rm", "cp", "mv", "ln", "stat", "cat", "head", "tail",
  "echo", "printf", "grep", "sed", "awk", "cut", "sort", "uniq", "wc", "tr", "tee", "tar",
  "chmod", "chown", "setfacl", "getfacl", "chattr", "lsattr", "which", "find",
  "whoami", "id", "groups", "useradd", "usermod", "groupadd", "systemctl", "service",
  "sysctl", "journalctl", "crontab", "visudo", "ufw", "apt", "apt-get", "dpkg",
  "hostname", "hostnamectl", "timedatectl", "lsb_release", "uname", "date",
  "ps", "df", "free", "uptime", "nproc", "lscpu", "lsblk", "env", "export", "openssl",
  "ip", "ss", "ping", "dig", "nslookup", "curl", "docker", "podman", "kubectl",
  "jq", "yq", "diff", "sha256sum", "md5sum", "base64", "file", "xargs",
  "apachectl", "nginx", "catalina.sh", "haproxy", "ansible-playbook", "terraform", "help", "man", "history", "clear",
];

export function completeWasmInput(line: string): string[] {
  const st = getVState();
  const parts = line.split(/\s+/);
  const last = parts[parts.length - 1] || "";
  if (parts.length <= 1 && !last.includes("/")) {
    return WASM_CMDS.filter((c) => c.startsWith(last)).sort();
  }
  const dirPart = last.includes("/") ? last.slice(0, last.lastIndexOf("/") + 1) : "";
  const prefix = last.includes("/") ? last.slice(last.lastIndexOf("/") + 1) : last;
  const searchDir = resolvePath(st.cwd, dirPart || ".");
  const items = listChildren(st, searchDir)
    .filter((it) => it.name.startsWith(prefix))
    .map((it) => dirPart + it.name + (it.isDir ? "/" : ""));
  return items;
}

function lookupJsonPath(doc: unknown, dotPath: string): { found: boolean; value: unknown } {
  let cur: unknown = doc;
  for (const seg of dotPath.split(".")) {
    if (!seg) continue;
    if (Array.isArray(cur)) {
      const idx = parseInt(seg, 10);
      if (Number.isNaN(idx) || idx < 0 || idx >= cur.length) return { found: false, value: undefined };
      cur = cur[idx];
    } else if (cur && typeof cur === "object") {
      const obj = cur as Record<string, unknown>;
      if (!(seg in obj)) return { found: false, value: undefined };
      cur = obj[seg];
    } else {
      return { found: false, value: undefined };
    }
  }
  return { found: true, value: cur };
}

function lookupIni(raw: string, section: string | undefined, key: string): { found: boolean; value: string } {
  let curSec = "";
  const wantKey = key.trim().toLowerCase();
  const wantSec = (section || "").trim().toLowerCase();
  for (const ln of raw.replace(/\r\n/g, "\n").split("\n")) {
    const t = ln.trim();
    if (!t || t.startsWith("#") || t.startsWith(";")) continue;
    if (t.startsWith("[") && t.endsWith("]")) { curSec = t.slice(1, -1).trim().toLowerCase(); continue; }
    const eq = t.indexOf("=");
    if (eq <= 0) continue;
    const k = t.slice(0, eq).trim().toLowerCase();
    const v = t.slice(eq + 1).trim().replace(/^['"]|['"]$/g, "");
    if (k === wantKey && (!wantSec || curSec === wantSec)) return { found: true, value: v };
  }
  return { found: false, value: "" };
}

function lookupYaml(raw: string, dotPath: string): { found: boolean; value: string } {
  const parts = dotPath.split(".");
  const stack: { indent: number; key: string }[] = [];
  const listIdx = new Map<number, number>();
  for (const rawLine of raw.replace(/\r\n/g, "\n").split("\n")) {
    const t = rawLine.trim();
    if (!t || t.startsWith("#") || t === "---" || t === "...") continue;
    const indent = rawLine.length - rawLine.trimStart().length;
    while (stack.length && stack[stack.length - 1].indent >= indent) {
      const pop = stack.pop()!;
      listIdx.delete(pop.indent);
    }
    if (t.startsWith("- ")) {
      const idx = listIdx.get(indent) || 0;
      listIdx.set(indent, idx + 1);
      stack.push({ indent, key: String(idx) });
      const rest = t.slice(2).trim();
      const col = rest.indexOf(":");
      if (col > 0) {
        const k = rest.slice(0, col).trim();
        const v = rest.slice(col + 1).trim().replace(/^['"]|['"]$/g, "");
        const pk = [...stack.map((f) => f.key), k];
        if (pk.length === parts.length && pk.every((p, i) => p === parts[i])) return { found: true, value: v };
        if (!v) stack.push({ indent: indent + 2, key: k });
      }
      continue;
    }
    const col = t.indexOf(":");
    if (col <= 0) continue;
    const k = t.slice(0, col).trim();
    const v = t.slice(col + 1).replace(/\s+#.*$/, "").trim().replace(/^['"]|['"]$/g, "");
    stack.push({ indent, key: k });
    const pk = stack.map((f) => f.key);
    if (pk.length === parts.length && pk.every((p, i) => p === parts[i])) return { found: true, value: v };
    if (v) stack.pop();
  }
  return { found: false, value: "" };
}

export function gradeWasmCheck(c: WasmCheckSpec): CheckResult {
  const st = getVState();
  const base: CheckResult = { id: c.id, desc: c.desc, kind: c.kind, points: c.points, earned: 0, passed: false, message: "" };
  const pass = (msg: string, actual = "") => ({ ...base, passed: true, earned: c.points, message: msg, actual });
  const fail = (msg: string, actual = "", expect = "") => ({ ...base, message: msg, actual, expect });

  switch (c.kind) {
    case "file_exists": {
      const f = c.path ? st.files[c.path] : undefined;
      if (c.absent) return !f ? pass("path absent", "absent") : fail(`${c.path} still exists`, "present", "absent");
      if (!f) return fail(`${c.path} does not exist`, "missing", c.path);
      if (c.minLines && countLines(f.content) < c.minLines) {
        return fail(`${c.path} has ${countLines(f.content)} lines, need >= ${c.minLines}`, String(countLines(f.content)), `>= ${c.minLines}`);
      }
      return pass("exists", c.path);
    }
    case "file_contains": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return fail(`${c.path} missing`, "missing", c.contains);
      const hit = f.content.includes(c.contains || "");
      if (c.absent) return !hit ? pass("unwanted text absent", "absent") : fail(`${c.path} still contains ${JSON.stringify(c.contains)}`, "present", "absent");
      if (!hit) return fail(`${c.path} missing ${JSON.stringify(c.contains)}`, "not found", c.contains);
      if (c.minLines && countLines(f.content) < c.minLines) {
        return fail(`${c.path} has ${countLines(f.content)} lines, need >= ${c.minLines}`, String(countLines(f.content)), `>= ${c.minLines}`);
      }
      return pass("content matched", c.contains);
    }
    case "file_executable": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return fail(`${c.path} missing`, "missing", "executable");
      return (f.mode & 0o111) !== 0 ? pass("file is executable", f.mode.toString(8)) : fail(`mode=${f.mode.toString(8)} is not executable`, f.mode.toString(8), "+x");
    }
    case "file_mode": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return fail(`${c.path} missing`, "missing", c.mode);
      const actual = f.mode.toString(8).padStart(4, "0");
      const want = (c.mode || "").padStart(4, "0");
      return actual === want ? pass(`permissions matched (${actual})`, actual) : fail(`mode=${actual}, want ${want}`, actual, want);
    }
    case "symlink_target": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f?.symlink) return fail(`${c.path} is not a symlink`, "not-link", c.target);
      return f.symlink === c.target ? pass("symlink target matched", f.symlink) : fail(`target=${f.symlink}, want ${c.target}`, f.symlink, c.target);
    }
    case "user_exists": {
      const u = c.user ? st.users[c.user] : undefined;
      return u ? pass(`user ${u.name} exists`, u.name) : fail(`user ${c.user} not found`, "missing", c.user);
    }
    case "user_group": {
      const u = c.user ? st.users[c.user] : undefined;
      if (!u) return fail(`user ${c.user} not found`, "missing", c.group);
      return u.groups.includes(c.group || "") ? pass(`${c.user} in ${c.group}`, u.groups.join(",")) : fail(`${c.user} not in ${c.group}`, u.groups.join(","), c.group);
    }
    case "service_active": {
      const u = c.target ? st.units[c.target] : undefined;
      return u?.active === "active" ? pass(`${u.name} active`, "active") : fail(`${c.target} not active`, u?.active || "missing", "active");
    }
    case "service_enabled": {
      const u = c.target ? st.units[c.target] : undefined;
      return u?.enabled ? pass(`${u.name} enabled`, "true") : fail(`${c.target} not enabled`, "false", "true");
    }
    case "sysctl_value": {
      const val = c.key ? st.sysctl[c.key] || "" : "";
      return val === c.equals ? pass(`${c.key}=${val}`, val) : fail(`${c.key}=${val}, want ${c.equals}`, val, c.equals);
    }
    case "ufw_rule": {
      const ok = st.ufwRules.some((r) => (r.to.includes(c.target || "") || r.from.includes(c.target || "")) && (!c.action || r.action.includes(c.action.toUpperCase())));
      return ok ? pass(`UFW rule matched`, c.target) : fail(`missing UFW rule for ${c.target}`, "not found", c.target);
    }
    case "user_shell": {
      const u = c.user ? st.users[c.user] : undefined;
      if (!u) return fail(`user ${c.user} not found`, "missing", c.shell);
      return u.shell === c.shell ? pass("shell matched", u.shell) : fail(`shell=${u.shell}, want ${c.shell}`, u.shell, c.shell);
    }
    case "user_locked": {
      const u = c.user ? st.users[c.user] : undefined;
      if (!u) return fail(`user ${c.user} not found`, "missing", "locked");
      const want = !c.absent;
      return u.locked === want ? pass(`locked=${u.locked}`, String(u.locked)) : fail(`locked=${u.locked}, want ${want}`, String(u.locked), String(want));
    }
    case "group_exists": {
      const g = c.group ? st.groups[c.group] : undefined;
      if (c.absent) return !g ? pass("group absent", "absent") : fail(`group ${c.group} exists`, "present", "absent");
      return g ? pass(`group ${g.name} exists`, String(g.gid)) : fail(`group ${c.group} not found`, "missing", c.group);
    }
    case "file_owner": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return fail(`${c.path} missing`, "missing", c.owner);
      const got = c.group ? `${f.owner}:${f.group}` : f.owner;
      const want = c.group ? `${c.owner || f.owner}:${c.group}` : c.owner || "";
      return got === want ? pass(`owner matched (${got})`, got) : fail(`owner=${got}, want ${want}`, got, want);
    }
    case "container_running": {
      const ct = ensureContainers(st).find((x) => x.name === c.target || x.id.startsWith(c.target || ""));
      if (c.absent) return !ct || !ct.running ? pass("container stopped", "stopped") : fail(`${c.target} still running`, "running", "stopped");
      return ct?.running ? pass(`${ct.name} is running`, ct.status) : fail(`${c.target} not running`, "stopped", "running");
    }
    case "regex_match": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return c.absent ? pass("file absent", "absent") : fail(`${c.path} missing`, "missing", c.regex);
      if (c.minLines && countLines(f.content) < c.minLines) return fail(`${c.path} has ${countLines(f.content)} lines, need >= ${c.minLines}`, String(countLines(f.content)), `>= ${c.minLines}`);
      let re: RegExp;
      try { re = new RegExp(c.regex || ""); } catch { return fail(`invalid regex ${c.regex}`, "", c.regex); }
      const hit = re.test(f.content);
      if (c.absent) return !hit ? pass("pattern absent", "absent") : fail(`${c.path} still matches /${c.regex}/`, "matched", "absent");
      return hit ? pass("pattern matched", c.regex) : fail(`${c.path} did not match /${c.regex}/`, "no match", c.regex);
    }
    case "json_key": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return fail(`${c.path} missing`, "missing", c.key);
      let doc: unknown;
      try { doc = JSON.parse(f.content); } catch { return fail("invalid JSON", "invalid", "valid"); }
      const r = lookupJsonPath(doc, c.key || "");
      if (c.absent) return !r.found ? pass("key absent", "absent") : fail(`key ${c.key} present`, String(r.value), "absent");
      if (!r.found) return fail(`key ${c.key} missing`, "missing", c.equals || c.contains);
      const got = String(r.value);
      if (c.equals && got !== c.equals) return fail(`${c.key}=${got}, want ${c.equals}`, got, c.equals);
      if (c.contains && !got.includes(c.contains)) return fail(`${c.key}=${got} missing ${c.contains}`, got, c.contains);
      return pass(`${c.key}=${got}`, got);
    }
    case "ini_value":
    case "systemd_directive": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return fail(`${c.path} missing`, "missing", c.key);
      const r = lookupIni(f.content, c.section, c.key || "");
      if (c.absent) return !r.found ? pass("key absent", "absent") : fail(`${c.key}=${r.value} still present`, r.value, "absent");
      if (!r.found) return fail(`${c.key} missing`, "missing", c.equals || c.contains);
      if (c.equals && r.value !== c.equals) return fail(`${c.key}=${r.value}, want ${c.equals}`, r.value, c.equals);
      if (c.contains && !r.value.includes(c.contains)) return fail(`${c.key}=${r.value} missing ${c.contains}`, r.value, c.contains);
      return pass(`${c.key}=${r.value}`, r.value);
    }
    case "yaml_key": {
      const f = c.path ? st.files[c.path] : undefined;
      if (!f) return fail(`${c.path} missing`, "missing", c.key);
      const r = lookupYaml(f.content, c.key || "");
      if (c.absent) return !r.found ? pass("key absent", "absent") : fail(`${c.key}=${r.value} still present`, r.value, "absent");
      if (!r.found) return fail(`${c.key} missing`, "missing", c.equals || c.contains);
      if (c.equals && r.value !== c.equals) return fail(`${c.key}=${r.value}, want ${c.equals}`, r.value, c.equals);
      if (c.contains && !r.value.includes(c.contains)) return fail(`${c.key}=${r.value} missing ${c.contains}`, r.value, c.contains);
      return pass(`${c.key}=${r.value}`, r.value);
    }
    case "command_exit": {
      const r = execWasmScript(c.command || "", false);
      const want = c.expect ? parseInt(c.expect, 10) : 0;
      if (r.exitCode !== want) return fail(`exit=${r.exitCode}, want ${want}`, String(r.exitCode), String(want));
      const out = (r.stdout + "\n" + r.stderr).trim();
      if (c.contains && !out.includes(c.contains)) return fail(`output missing ${c.contains}`, out, c.contains);
      return pass(`command exited ${r.exitCode}`, String(r.exitCode));
    }
    case "tcp_listen": {
      const open = [22, 80, 5432, 8080, 9100].includes(c.port || 0) || ensureContainers(st).some((x) => x.running && x.ports.includes(`:${c.port}->`));
      if (c.absent) return !open ? pass(`port ${c.port} closed`, "closed") : fail(`port ${c.port} open`, "open", "closed");
      return open ? pass(`port ${c.port} listening`, String(c.port)) : fail(`port ${c.port} not listening`, "closed", String(c.port));
    }
    case "lvm_vg":
    case "lvm_lv":
    case "mount_exists":
    case "file_attr":
    case "acl_contains":
    case "http_status": {
      if (c.kind === "mount_exists") {
        const fstab = st.files["/etc/fstab"]?.content || "";
        return fstab.includes(c.target || c.path || "") ? pass("mount configured", c.target || c.path) : fail(`mount ${c.target || c.path} not found`, "missing", c.target || c.path);
      }
      if (c.kind === "http_status") {
        const r = execWasmScript(`curl -I ${c.url || "http://localhost"}`, false);
        const want = String(c.status || 200);
        return r.stdout.includes(want) ? pass(`HTTP ${want}`, want) : fail(`HTTP check failed`, r.stdout, want);
      }
      return fail(`"${c.kind}" requires local Linux container runtime (install locally for full kernel check)`, "wasm-preview", "local-linux");
    }
    default:
      return fail(`unknown check kind ${c.kind}`, "", "");
  }
}
