<p align="center">
  <img src="assets/banner.png" alt="linux-forge — All-in-One Linux, Middleware, DevOps & IaC Lab Simulator" width="100%" />
</p>

<h1 align="center">linux-forge</h1>

<p align="center">
  An all-in-one, completely independent Linux, Middleware, Apache, Tomcat, Web/App Server Troubleshooting, DevOps, DevSecOps, Data Ops, Platform/IDP, Ansible, Terraform, Cloud &amp; Kubernetes Lab Simulator — built from scratch with <strong>zero external Go dependencies</strong>, <strong>real multi-runtime containers</strong>, <strong>direct OTA updates</strong>, and a <strong>browser WASM nightly</strong>.
</p>

<p align="center">
  <img alt="CI" src="https://img.shields.io/github/actions/workflow/status/WhoisMonesh/linux-forge/ci.yml?branch=main&style=flat-square&label=CI" />
  <img alt="Version" src="https://img.shields.io/badge/version-v0.7.1-10b981?style=flat-square" />
  <img alt="WASM Nightly" src="https://img.shields.io/badge/WASM%20Nightly-dev%20branch-a78bfa?style=flat-square" />
  <img alt="Tasks" src="https://img.shields.io/badge/tasks-7%2C242%20(7%2C102%20labs%20%2B%20140%20MCQs)-10b981?style=flat-square" />
  <img alt="Tracks" src="https://img.shields.io/badge/tracks-31-06b6d4?style=flat-square" />
  <img alt="Go stdlib" src="https://img.shields.io/badge/Go-zero%20external%20deps-00ADD8?style=flat-square&logo=go&logoColor=white" />
  <img alt="License" src="https://img.shields.io/badge/license-Apache--2.0-slate?style=flat-square" />
</p>

> **Try Zero-Install Browser WASM Nightly (`dev` branch):**  
> Open https://whoismonesh.github.io/linux-forge/ to run pure-browser mode with live virtual root shell, `docker`, `jq`, `yq`, Edit/Diff modal, 3-tier hints, SRS, and Topology/Chaos drills — zero install required!

## Highlights

- **7,242 completely unique tasks across 31 tracks:** **7,102** hands-on labs (**6,873** with full pre-staged multi-section configs + **229** live CLI labs, including **20 Capstone SEV-1 Multi-Fault Outage scenarios**) + **140** scenario MCQs. Zero duplicates, zero heredocs (`<<EOF`), 100% **Root cause & fix:** explanations, 100% **3-tier progressive hints**.
- **29 typed & behavioral check kinds:** `regex_match`, `json_key`, `yaml_key`, `ini_value`, `systemd_directive`, `command_exit`, `tcp_listen`, `http_status`, `absent`, `minLines`, plus classic Linux user/perm/ACL/LVM/UFW/systemd/container checks — **1,197** labs upgraded off brittle substrings.
- **Deep seeded `{{.param}}` templates:** **110** flagship labs randomize hosts, environments, tickets, owners, and graded IPs per 6-hex-char seed.
- **In-browser File Editor & Live Unified Diff (`FileEditorModal`):** `View | Edit | Diff vs Initial`, `Save & Re-check`, baseline sync on reset, and live `Δ N changed` pill.
- **Skill Trees, Spaced Repetition (SRS) & Multi-Node Topology:** 7 interactive roadmaps with completion rings, `1d → 3d → 7d → 14d → 30d` SRS review queue, live SVG topology graph + 5 chaos fault drills, downloadable `linux-forge-certificate.svg`, and a real 4-container mesh (`./lf topology-up` using `deploy/topology/`).
- **CI, Release & Smoke Verification:** `ci.yml` runs strict schema/weight/regex/3-tier-hint validation, full 3-phase E2E grading across all 7,092 labs, `scripts/smoke_check.py`, and code-split Vite UI (`index` chunk `~76 kB`). `release.yml` cross-compiles 5-target release binaries + `SHA256SUMS.txt`.
- **Strict answer-key separation:** `runtime/` (`question.md`, `setup.sh`) vs. `private/` (`checks.json`, `hints.md`, `solution.md`). `private/` is never mounted inside candidate containers.
- **Retry Failed Tasks (fresh seed, fresh names):** One-click **`Retry Failed (N) · Fresh Names`** on Results and **`Retry (N)`** in Attempt History with a fresh-seed guarantee loop and **`retry · fresh names`** header pill.
- **Progress records ALL modes:** **Training**, **Mastery**, and **Exam** attempts are saved locally in `history.json` (always marshals as `[]`, never `null`), with inline SVG score trend chart, pass streak, weakest-track recommendations, and Export / Import JSON.
- **Direct OTA Update System (`main` + `dev`):** Built-in `VERSION` (`0.7.0`), `-ldflags` commit stamping, `GET /api/update/status`, auto-popup **"New Version Available"** modal with changelog, self-restart in local Go mode, `linux-forge update --profile <mode>`, and optional host watcher `scripts/ota-watch.sh`.
- **Multi-runtime container support:** Built-in root sandbox (zero Docker), `lite` (Docker / OrbStack / Podman), **native Apple Silicon `container` (`--profile apple`, macOS 26+)**, and optional real **k3s + KEDA** stack (`./lf k3s-up`).
- **Foolproof `./lf dev` launcher:** Auto-rebuilds `web/dist` if built with a non-root base (`/linux-forge/`), auto-picks a free port (`8091`, `8095`–`8099`), and supports `--test-ota` (`LF_COMMIT=0000000`).
- **Fully customizable UX:** `⚙ Settings` panel (Strict Exam / Guided Practice presets, hide Hints/Solution/Run/Quick Chips/Reset, terminal font slider, Dark/Light theme, Export/Import Notes & Bookmarks), **Custom Lab Builder (`+ Create Lab`)**, **`▶ Run & Verify`**, **`Run in Terminal`**, **Inspect File / Edit / Diff**, **Command Audit Log**, **7,242-lab `Cmd+K` search**, **12 Study Guides**, and **7 Career Roadmaps**.

## Architecture Comparison

| Capability | Classic Simulators | linux-forge |
|---|---|---|
| **Runtime footprint** | Heavy multi-VM stacks (8–16 GB RAM) | Instant built-in Root Sandbox (~20 MB), optional Docker/OrbStack/Podman, native Apple `container`, or browser WASM |
| **Tasks & Solutions** | Short stubs / `cat <<'EOF'` copy-paste | **7,242** unique tasks · **0** heredocs · inspect → surgical fix → verify + **Root cause & fix:** |
| **Answer-key boundary** | Single mounted folder | Strict `runtime/` vs. `private/` split |
| **Grading engine** | Serial Bash scripts | Parallel Go worker pool with `absent`, `minLines`, structural syntax, and 21 typed check kinds |
| **Retry workflow** | Manual restart, memorized names | One-click **Retry Failed (N) · Fresh Names** with guaranteed fresh seed |
| **Updates** | Manual git pull & rebuild | Direct OTA modal + `./lf update` + `scripts/ota-watch.sh` + WASM `version.json` / SW |
| **Go dependencies** | Large third-party trees | **Zero external Go dependencies** (pure stdlib) |

## Prerequisites (Auto-Installed by Scripts)

| Tool | Requirement | Purpose |
|---|---|---|
| **Git** | Required | Clone/update repository |
| **Go** | Required (`>= 1.24`, repo targets `1.26`) | Compile zero-dependency `lf-server` |
| **Node.js + npm** | Required (`>= 20`) | Build React + `xterm.js` web UI |
| **Python 3** | Recommended | Run `./lf validate` (`scripts/validate_banks.py`) |
| **curl** | Required | Fetch installer & health checks |
| **OrbStack / Docker / Podman / Apple `container`** | **Optional** | Real Ubuntu 24.04 container (`--profile docker\|lite\|apple`) & k3s+KEDA |

> **macOS Gatekeeper note for manual GitHub Release downloads:**  
> Prebuilt release binaries are not Apple Developer ID signed. The recommended install script (`install.sh`) builds locally with zero Gatekeeper prompt; if you download `lf-server-darwin-arm64` directly, verify `SHA256SUMS.txt` and run:  
> `xattr -d com.apple.quarantine ./lf-server-darwin-arm64 && chmod +x ./lf-server-darwin-arm64 && codesign --force --sign - ./lf-server-darwin-arm64`

## One-Command Install &amp; Launch

### macOS &amp; Linux
```bash
curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up
```
*(Flags: `--auto-up`, `--runtime=sandbox|orbstack|docker|podman|apple-container|skip`, `--ref=<tag>`, `--dry-run`, `--uninstall`, `--remove-runtime`)*

### Windows (PowerShell)
```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.ps1))) -AutoUp
```
*(Flags: `-AutoUp`, `-Runtime sandbox|docker|rancher|podman|skip`, `-Ref <tag>`, `-DryRun`, `-Uninstall`, `-RemoveRuntime`)*

## Complete Cleanup / Uninstall

Removes `linux-forge`, ALL labeled containers/volumes/networks/images (Docker, Podman, Apple `container`, k3s), `.data/`, CLI shims, `~/.linux-forge`, and shell `PATH` entries:

### macOS &amp; Linux
```bash
curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/uninstall.sh | bash
```
*(Preview: `-s -- --dry-run` · Keep runtimes: `-s -- --keep-runtime` · Remove runtimes too: `-s -- --remove-runtime`)*

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/uninstall.ps1 | iex
```
*(Preview: `-DryRun` · Keep runtimes: `-KeepRuntime` · Remove runtimes too: `-RemoveRuntime`)*

<details>
<summary><strong>Corporate Proxy, VPN &amp; Custom Root CA Support</strong></summary>

```bash
export HTTP_PROXY="http://proxy.corp.internal:8080"
export HTTPS_PROXY="http://proxy.corp.internal:8080"
export LF_EXTRA_CA_CERT="/path/to/corp-root-ca.crt"   # copied into gitignored deploy/certs/
# Last resort for TLS-intercepting networks (logged warning):
export LF_CURL_INSECURE=1

./lf up --profile docker
```
</details>

## Exam Banks &amp; Labs (7,242 Unique Tasks · 31 Tracks)

| Track | Type | Pool | Pre-Staged | Exam Draw | Pass | Focus |
|---|---|---:|---:|---:|---:|---|
| `foundations-root` | hands-on | **102** | 55 | 16 | 70% | Root, users, `sudoers.d`, SGID/sticky, ACLs, `chattr`, symlinks |
| `middleware-ops` | hands-on | **100** | 100 | 16 | 70% | Nginx reverse proxies, TLS, systemd units, journald, cron |
| `apache-httpd` | hands-on | **300** | 300 | 16 | 70% | Apache VirtualHosts, `mod_proxy`, `mod_ssl`, `apachectl -t/-S` |
| `tomcat-java-apps` | hands-on | **300** | 300 | 16 | 70% | Tomcat `server.xml`, `setenv.sh` JVM/G1GC, JNDI, RBAC |
| `app-servers-middleware` | hands-on | **320** | 320 | 16 | 70% | HAProxy, Traefik, Caddy, Gunicorn, uWSGI, PM2, PHP-FPM |
| `web-troubleshooting` | hands-on | **320** | 320 | 16 | 70% | Break/fix: 502/504, Apache/Nginx syntax, TLS, Tomcat OOM |
| `infra-sysadmin` | hands-on | **110** | 32 | 16 | 70% | LVM, ext4/xfs fstab, `/etc/hosts`, UFW, kernel `sysctl` |
| `linux-troubleshooting` | hands-on | **310** | 310 | 16 | 70% | Break/fix: SSH drop-ins, secrets perms, fstab, sysctl, cron |
| `networking-vpn-dns` | hands-on | **300** | 300 | 16 | 70% | BIND9 zones, CoreDNS, WireGuard VPN, Keepalived, `nftables` |
| `databases-messaging` | hands-on | **300** | 300 | 16 | 70% | PostgreSQL, MySQL/MariaDB, Redis, RabbitMQ, Kafka |
| `storage-backup-dr` | hands-on | **310** | 310 | 16 | 70% | ZFS datasets, mdadm RAID, NFS exports, Samba, Restic |
| `rhel-systemd-advanced` | hands-on | **310** | 310 | 16 | 70% | systemd `.socket`/`.path`/`.slice`, `tmpfiles.d`, `udev` |
| `edge-cdn-mail-voip` | hands-on | **310** | 310 | 16 | 70% | Postfix, Dovecot, Squid, Cloudflared, Suricata IDS |
| `devops-sre` | hands-on | **110** | 30 | 16 | 70% | Bash scripts, forensics, Docker, OpenSSL TLS pairs |
| `scripting-automation` | hands-on | **300** | 300 | 16 | 70% | Hardened Bash &amp; Python automation scripts |
| `sre-chaos-reliability` | hands-on | **310** | 310 | 16 | 70% | Chaos Mesh, k6 load tests, error budgets, runbooks |
| `observability-cicd` | hands-on | **90** | 90 | 16 | 70% | Prometheus (`promtool`), Loki, GitHub Actions, SLOs |
| `security-hardening` | hands-on | **100** | 25 | 16 | 70% | Lockout, UFW, SUID cleanup, `auditd`, `fail2ban`, SSH |
| `iam-ldap-sso` | hands-on | **310** | 310 | 16 | 70% | OpenLDAP LDIF, Kerberos, SSSD, OIDC/Keycloak, PAM |
| `security-compliance-devsecops` | hands-on | **310** | 310 | 16 | 70% | OPA Rego, Kyverno, Falco rules, AppArmor, Vault HCL |
| `ansible-automation` | hands-on | **110** | 110 | 16 | 70% | Inventories, live `ansible-playbook`, vault, handlers |
| `terraform-iac` | hands-on | **110** | 110 | 16 | 70% | AWS/GCP/Azure HCL, live `terraform validate/plan/apply` |
| `cloud-aws-gcp-azure` | hands-on | **300** | 300 | 16 | 70% | AWS IAM/S3, GCP IAM/GKE, Azure Bicep/AKS, Cloud-Init |
| `containers-k8s-ops` | hands-on | **100** | 100 | 16 | 70% | Hardened Dockerfiles, Compose, K8s RBAC/NetPol, Helm |
| `cicd-gitops-advanced` | hands-on | **300** | 300 | 16 | 70% | GitLab CI, Jenkinsfiles, Argo CD, Flux, Trivy gates |
| `kubernetes-troubleshooting` | hands-on | **310** | 310 | 16 | 70% | Break/fix: CrashLoop, ImagePull, OOM, Selector, PSA |
| `service-mesh-api-gw` | hands-on | **310** | 310 | 16 | 70% | Istio VirtualService/mTLS, Envoy, Kong, APISIX |
| `data-engineering-streaming` | hands-on | **310** | 310 | 16 | 70% | Airflow DAGs, Spark submit, dbt SQL, ClickHouse, CDC |
| `finops-platform-idp` | hands-on | **310** | 310 | 16 | 70% | Backstage IDP, Crossplane, KEDA, Karpenter, FinOps |
| `linux-cert-mcq` | mcq | **140** | — | 40 | 70% | Scenario MCQs spanning Linux, Infra, Security, K8s &amp; SRE |

## OTA Updates &amp; Developer Commands

```bash
./lf doctor                           # check prerequisites, version & container runtimes
./lf validate                         # run scripts/validate_banks.py (7,242 unique labs)
./lf test                             # strict 3-phase + alternate-seed + unit tests
./lf build                            # compile bin/lf-server (-ldflags) + web/dist
./lf dev                              # foolproof dev server (auto base-check & free port)
./lf dev --test-ota                   # preview the "New Version Available" OTA modal
./lf up --profile apple               # macOS 26+ native Apple Silicon container profile
./lf up --profile docker              # Docker / OrbStack / Podman real Ubuntu 24.04 PTY
./lf k3s-up && ./lf k3s-status        # optional real k3s + KEDA v2.16.1 cluster
./lf update --check                   # exit 10 if a newer commit exists
./lf update --profile lite            # fast-forward, rebuild & update container
./scripts/ota-watch.sh --interval 120 # optional host OTA watcher
```

## Repo Layout

```text
linux-forge/
├── VERSION                          # Release version injected via -ldflags (0.7.0)
├── assets/                          # banner.svg + rendered 1280×420 banner.png
├── banks/                           # 31 tracks (runtime/ vs private/ split, 7,242 tasks)
├── cmd/lf-server/                   # Pure-stdlib HTTP API, PTY bridge, grader server
├── deploy/
│   ├── apple/                       # Native Apple Silicon `container` CLI (up.sh / down.sh)
│   ├── certs/                       # Gitignored extra corporate root CA mount point
│   ├── k3s/                         # Optional real k3s + KEDA v2.16.1 stack
│   └── linux/                       # Ubuntu 24.04 Dockerfile + Compose (proxy/CA/ldflags)
├── internal/
│   ├── bank/                        # Loader, runtime/private split, template renderer
│   ├── draw/                        # Seeded deterministic & adaptive weak-domain sampler
│   ├── grader/                      # Parallel grader (absent, minLines, 21 kinds) + 3-phase tests
│   ├── history/                     # Durable attempt ledger (failedIds, [] JSON, analytics)
│   ├── linuxsim/                    # Isolated root sandbox, live IaC/MW tools, audit log
│   ├── server/                      # Routes, OTA, Retry, container PTY WS, search, guides
│   ├── session/                     # State machine, mode gates, RetryOfSeed, Recorded()
│   └── updater/                     # GitHub OTA checker, changelog, self-restart updater
├── scripts/
│   ├── install.sh / install.ps1     # Interactive cross-platform installers
│   ├── uninstall.sh / uninstall.ps1 # Complete cleanup uninstallers
│   ├── ota-watch.sh                 # Host-side OTA watcher (no docker.sock mount)
│   └── validate_banks.py            # Permanent zero-heredoc, sed, root-cause CI validator
├── web/                             # React + TypeScript + Vite + xterm.js SPA + UpdateBanner
└── lf                               # CLI launcher (doctor, validate, test, build, dev, up, update, k3s-*)
```

## License

Licensed under the [Apache License 2.0](LICENSE). All code and question banks are written from scratch as an independent open-source project.
