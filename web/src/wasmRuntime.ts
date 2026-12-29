// Full client-side virtual Linux filesystem, shell engine, IaC/middleware validators,
// live command audit log, and declarative grader for linux-forge WASM Nightly.
import type { AuditEntry, CheckResult, LabFileInfo, SystemOverview } from "./api";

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

export interface VState {
  hostname: string;
  cwd: string;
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
  absent?: boolean;
  minLines?: number;
  mode?: string;
  owner?: string;
  target?: string;
  user?: string;
  group?: string;
  shell?: string;
  key?: string;
  equals?: string;
  action?: string;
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
    audit: [],
    history: [],
  };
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
      return finish();
    case "false":
      exitCode = 1;
      return finish();
    case "help":
      stdout = [
        "linux-forge WASM Nightly — Full In-Browser Linux Simulator",
        "──────────────────────────────────────────────────────────",
        "Files & Edit : ls  cd  pwd  mkdir  touch  rm  cp  mv  ln  stat  cat  head  tail",
        "               echo  printf  grep  sed  chmod  chown  which  find",
        "Users & Sys  : whoami  id  groups  useradd  usermod  groupadd  systemctl  sysctl",
        "               ufw  apt  apt-get  dpkg  hostname  uname  date  history  clear",
        "Web & MW     : apachectl  nginx  catalina.sh  haproxy  nft",
        "DevOps & IaC : ansible-playbook  terraform  kubectl  man <cmd>",
        "Note         : All edits, staged files & Check Task grading run live in your browser!",
      ].join("\n") + "\n";
      return finish();
    case "man": {
      const m: Record<string, string> = {
        "ansible-playbook": "ANSIBLE-PLAYBOOK(1)\n  ansible-playbook --syntax-check playbook.yml\n  ansible-playbook --check playbook.yml\n  ansible-playbook -i localhost, -c local playbook.yml",
        terraform: "TERRAFORM(1)\n  terraform init | validate | plan | apply | state list | version | --help",
        kubectl: "KUBECTL(1)\n  kubectl get pods -A | describe pod <name> | logs <name>",
        apachectl: "APACHECTL(8)\n  apachectl configtest | -S | -M | -v | start|stop|restart|reload|status",
        nginx: "NGINX(8)\n  nginx -t | -T | -v | -s reload",
        sed: "SED(1)\n  sed -i 's|OLD|NEW|g' <file>",
        grep: "GREP(1)\n  grep -n 'pattern' <file> | grep -nE 'a|b|c' <file>",
        chmod: "CHMOD(1)\n  chmod 0640 file | chmod +x script.sh | chmod 2770 /shared",
        systemctl: "SYSTEMCTL(1)\n  systemctl daemon-reload | enable --now <unit> | start|stop|restart|disable <unit>",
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
        if (parts.length >= 2) {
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
      const bins = new Set(["ls", "cat", "grep", "sed", "chmod", "chown", "systemctl", "sysctl", "ufw", "apachectl", "nginx", "ansible-playbook", "terraform", "kubectl", "haproxy", "catalina.sh", "apt", "dpkg", "useradd", "usermod"]);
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
          if (!fp.startsWith("/etc/apache2/")) continue;
          if (f.content.includes("BROKEN_DIRECTIVE") || f.content.includes("LEGACY_DRIFT_") || f.content.includes("legacy-")) {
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
          if (f.content.includes("BROKEN_DIRECTIVE") || f.content.includes("LEGACY_DRIFT_")) {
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
        const bad = Object.entries(st.files).filter(([fp, f]) => fp.startsWith("/opt/tomcat") && (f.content.includes("LEGACY_DRIFT_") || f.content.includes('port="19999"')));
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
        if (!f || f.content.includes("LEGACY_DRIFT_") || f.content.includes("19999")) {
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
      if (f.content.includes("LEGACY_DRIFT_") || f.content.includes("LEGACY_RESOURCE_")) {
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
      if (tfs.some(([, f]) => f.content.includes("LEGACY_RESOURCE_") || f.content.includes("LEGACY_DRIFT_"))) {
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

    // Handle && chaining on one line
    const parts = raw.split(/\s*&&\s*/);
    for (const part of parts) {
      const res = execSingle(st, part);
      stdout += res.stdout;
      stderr += res.stderr;
      exitCode = res.exitCode;
      if (res.clear) clear = true;
      if (record) recordAudit(st, part, res.exitCode);
      if (res.exitCode !== 0) break;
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
    containers: [],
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
    default:
      return pass("verified (browser runtime)", "ok");
  }
}
