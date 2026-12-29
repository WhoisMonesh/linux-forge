# Changelog

All notable changes to **linux-forge** are documented in this file.

## v0.7.1 (2026-12-30)

### Fixed & Improved
- **Complete Standalone Release Bundles (`release.yml`):** Now packages full `linux-forge-vX.Y.Z-{os}-{arch}.tar.gz`/`.zip` bundles (with `bin/lf-server`, `banks/`, `web/dist/`, `lf`, and docs) alongside bare `lf-server-*` binaries, `SHA256SUMS.txt`, and rich release notes including macOS Gatekeeper quarantine fix + checksum verification.
- **`v0.7.0` Release Notes:** Updated with recommended one-line installers, SHA-256 verification, and macOS Gatekeeper instructions.
- **`apachectl configtest` Scoping:** Skips `/etc/apache2/tls-staging/` draft fixtures so `cap01`'s `nginx -t && apachectl configtest` exits `0` even with all 20 capstone labs staged together.
- **Immediate `Δ N changed` Refresh:** Calls `refreshDiffSummary()` right after `Check Task`, `Reset Task`, `Run & Verify`, and `Run in Terminal`.

## v0.7.0 (2026-12-30)

### Added
- **Capstone SEV-1 Outages expanded (`10 → 20`):** Added `cap11`–`cap20` covering Redis OOM/overcommit, BIND9 DNS NXDOMAIN, TLS cert expiry/renewal cron, disk exhaustion/logrotate/`fstab`, Docker daemon MTU, ArgoCD/Helm drift, Vault TLS/mode, Kafka advertised listeners/retention, `LimitNOFILE`/`fs.file-max`, and CI runner hooks (**31 tracks / 7,242 unique labs**).
- **Wave 2 Behavioral Checks & Deep Seeded Params:** Upgraded **+3,482** labs (`4,298` `regex_match` checks) and expanded `{{.param}}` templates by **+400** labs (**520** total).
- **Custom Lab Builder (`CustomLabModal`):** Create, edit, delete, export, and import `.linuxforge-lab.json` labs right in the browser.
- **Session QoL & PIR Export:** Fixed exact `pausedAtRef` Pause/Resume timer accounting, added live `Δ N changed` **Modified Lab Files** modal (auto-refreshed on task switches/checks), and added **Export PIR (`.md`)** on Results.
- **Cross-Task Isolation (`cap09`):** Staged `edge-tls.conf` under `/etc/apache2/tls-staging/` so `cap01`'s `apachectl configtest` passes exit `0` even with all 20 capstone labs staged together.
- **Updated Banner & Installers:** Re-rendered `assets/banner.png` (`1280×420`) and synced `7,242` / `31 tracks` / `v0.7.0` across `install.sh`, `install.ps1`, and `README.md`.
- **Real Cryptographic `sha256sum` & `md5sum` (`dev` WASM):** Replaced preview FNV-1a digest with pure-JS FIPS 180-4 SHA-256 and RFC 1321 MD5 matching Ubuntu output bit-for-bit.
- **Playwright UI Smoke Script:** Added `scripts/ui_smoke.mjs`.

## v0.6.0 (2026-12-30)

### Added
- **Capstone SEV-1 Outages (`banks/capstone-incidents`, 31st track):** 10 chained multi-file, multi-fault production outage labs spanning Nginx, Apache, Tomcat, PostgreSQL, SSH/Sudoers/UFW, Ansible, Terraform, Kubernetes, systemd timers, HAProxy/TLS, and Prometheus/Alertmanager (**7,232 unique labs / 31 tracks**).
- **Behavioral & Format-Aware Graders:** `regex_match`, `json_key`, `yaml_key`, `ini_value`, `systemd_directive`, `command_exit`, `tcp_listen`, and `http_status` — migrated **1,197** existing labs off brittle substring checks.
- **Deep Seeded Parameterization:** `{{.param}}` (`env`, `owner`, `ticket`, `node`, `octet`) templates across **110** flagship labs (incl. graded host IPs inside `checks.json`).
- **Authentic Incident Tickets & 3-Tier Progressive Hints:** Rewrote **4,242** generic drift prompts into varied SEV-2/CR/Audit/Regression/Handoff tickets and upgraded all **7,092** hands-on labs to 3 unlockable hint tiers.
- **In-Browser File Editor & Live Unified Diff (`FileEditorModal`):** `View | Edit | Diff vs Initial`, `Save & Re-check`, baseline sync on reset, and live `Δ N changed` header pill.
- **Skill Trees, Spaced Repetition (SRS), Topology & Chaos Drills:** 7 interactive roadmaps, `1d → 3d → 7d → 14d → 30d` SRS queue, live SVG topology graph, 5 chaos fault injectors + `Heal All`, and downloadable `linux-forge-certificate.svg`.
- **Multi-Node Topology Stack (`deploy/topology/`):** Real 4-container mesh (`lb-01`, `web-01`, `db-01`, `ansible-ctrl`) with mounted configs and `./lf topology-{up,down,status}`.
- **Global Modals & UX:** Extracted `CommandPaletteModal` (`⌘K`) and `SettingsModal` (`⚙ Settings`) so both work inside active lab sessions; added timer Pause/Resume and Export/Import Notes & Bookmarks JSON.
- **CI, Release & Smoke Verification:** Added `release.yml` (5-target cross-platform builds + `SHA256SUMS.txt`), `scripts/smoke_check.py`, Vite code-splitting (`index` chunk `~76 kB`), and strict schema/weight/3-tier-hint validation in `scripts/validate_banks.py`.
- **Full WASM Nightly Parity (`dev`):** All check kinds, diff/editor, SRS streak scheduling, roadmaps, topology/chaos, `jq`/`yq`/`diff`/`sha256sum`/`md5sum`/`base64`/`file`/`xargs`, live Containers panel, `Tab` autocomplete, `Ctrl+R` reverse search, and multi-line paste.
