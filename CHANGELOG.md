# Changelog

All notable changes to **linux-forge** are documented in this file.

## v0.9.0 (2027-01-02)

### Highlights
- **Real Linux Container Probes (All 27 Check Kinds):**
  - Added `internal/grader/real_probes.go` (and `real_probes_test.go`) so when running in a container profile (`docker`, `lite`, `apple`, `full`), **every single check kind** (`user_*`, `group_exists`, `file_exists`, `file_mode`, `file_owner`, `file_executable`, `symlink_target`, `acl_contains`, `file_attr`, `service_*`, `process_absent`, `ufw_*`, `sysctl_value`, `lvm_*`, `mount_exists`, `cron_contains`, `package_installed`, `container_running`, `tcp_listen`) queries the real `ubuntu:24.04` container directly — bypassing `linuxsim` completely.
- **Full Container Server Bridge:**
  - Routed `handleSystemOverview`, `handleSystemFiles`, `handleTopology`, and single-lab `handleSystemReset` directly to the running `linux-forge-lab-node` container via `internal/server/container_exec.go` (with automatic fallback to `linuxsim` in sandbox mode).
  - Fixed `handleSystemReset` to strictly respect single-lab isolation.
- **Runtime Verification Across All 30 Hands-On Banks (+6,842 Checks):**
  - Added **6,842 portable `command_exit` checks** (`id: "rt_verify"`) across all remaining file-edit-only labs using POSIX `grep -qE` / `test -x` / `test -e`, synced every `exam.json` weight, and passed all **7,102** hands-on labs end-to-end in CI.
- **Upgraded `ubuntu:24.04` Lab Container Image (`deploy/linux/Dockerfile`):**
  - Added real `bind9`, `postgresql`, `redis-server`, `prometheus` (`promtool`), `docker.io`, `kubectl` (`v1.32.0`), and `helm` (`v3.17.0`) with `amd64`/`arm64` auto-detection and `LF_CURL_INSECURE=1` fallback.
- **Clean Install Commands:**
  - Removed `--auto-up` / `-AutoUp` from `scripts/install.sh`, `scripts/install.ps1`, `README.md`, `otaUser.ts`, `generate_wasm_data.py`, and release notes.

## v0.8.1 (2027-01-02)

### Added & Improved
- **Real Container Execution Bridge (`internal/server/container_exec.go`):**
  - When a container profile (`docker`, `lite`, `apple`, `full`) is active and `linux-forge-lab-node` is running, lab seeding (`setup.sh`), `Run Solution`, File Inspector (`View` / `Edit` / `Diff vs Initial` / `Δ N changed`), and grading now execute directly inside the real `ubuntu:24.04` container with timeout protection and path-traversal guards (automatically falling back to `linuxsim` when in sandbox mode or when no container is running).
  - Added optional `ReadFileFn` and `ExecFn` hooks in `internal/grader/grader.go` and `internal/grader/behavioral.go` plus unit tests in `internal/server/container_exec_test.go`.
- **100% Clean Lab Content (0 Synthetic Drift Tokens):**
  - Replaced all synthetic placeholder drift tokens (`deprecated_*`, `old_pipeline_dag`, `SIMULATED_WG_KEY`, `LegacyPlaceholder_oXXX`, `broken-dev`) across **8,218 bank files** with realistic, domain-specific configuration tokens.
  - Added a permanent `SYNTHETIC_TOKEN_RE` regression guard to `scripts/validate_banks.py`.
- **Capstone Live Behavioral Checks:**
  - Added real `command_exit` verification checks to `capstone-incidents` (`cap01`, `cap06`, `cap12`, `cap16`, `cap18`) and synced their `exam.json` weights.

## v0.8.0 (2027-01-02)

### Highlights
- **Single-Lab Isolation & Core Engine Fixes:**
  - Strict single-lab isolation across all 30 hands-on banks (`labMu`, `activeSeededQID`, `savedQResults`, `mergeSavedResults`): `handleStart` seeds only the first lab, `handleFocus` grades the leaving lab and resets cleanly before seeding the next lab, and `handleResetOne` / `handleReset` wipe stale `.data/sandbox` state cleanly.
  - Fixed `handleStart` wiping the active sandbox before checking `ErrAlreadyRunning`.
  - `ChangedFiles()` now tracks **newly created files** alongside modified baseline files; `cmdCurl` honors `-o` / `-w '%{http_code}'` in both Go `linuxsim` and browser WASM `wasmRuntime.ts`.
  - Added `FocusGapCap = 90s`, expired-session guards on `Focus`/`Answer`, `StateEnded` solution unlock, `sameParamsMap` retry uniqueness, and the `"set"` shell builtin in both Go `linuxsim` and browser `wasmRuntime.ts` (so all `set -euo pipefail` scripts run cleanly).
- **100% Pre-Staged Hands-On Labs (`7,102 / 7,102`):**
  - Added idempotent `setup.sh` scripts for all **229** missing hands-on labs (`devops-sre`: 80, `infra-sysadmin`: 68, `foundations-root`: 56, `security-hardening`: 25).
  - Enforced `setup.sh` existence in `scripts/validate_banks.py` so every future PR maintains 100% pre-staging.
- **Unified WASM Browser Mode + Real Container Profile Routing:**
  - Merged the pure-browser WASM engine (`cmd/lf-wasm`, `wasmBridge.ts`, `wasmRuntime.ts`, `otaWasm.ts`, `nightly-pages.yml`) cleanly into `main`.
  - Fixed `otaWasm.ts` self-update guard and `ReportIssueModal.tsx` WASM compatibility.
  - Routed `docker`, `lite`, `apple`, and `full` profiles to `serveContainerWS` when `linux-forge-lab-node` is running, exposed `containerActive` / `containerEngine` in `/api/info`, and added a clear runtime badge in the UI (`Real Linux (<engine>)` / `Browser WASM` / `sandbox: ready`).
- **Scoped File Inspector & Always-Visible GitHub Issue Reporting:**
  - Added `internal/server/issues.go` (`GET /api/issues/status`, `POST /api/issues/report`) and `ReportIssueModal.tsx` (replacing `+ Create Lab`).
  - Placed **`⚑ Report Issue`** in the top `q-strip` bar above every hands-on lab and MCQ (both training and exam modes) and added Flag to MCQ `q-strip`.
  - Upgraded `FileEditorModal.tsx` to a multi-file scoped switcher showing strictly the active lab's files (expanded path detection, resets tab/diff on file switch), scoped the `Δ N changed` modal, fixed the `api.focus` race, paused-timer countdown bug, and `Escape` closing all modals.
- **Cross-OS Stable Updater, `lf` CLI & Scripts:**
  - `stable`/`main` now notifies **only** on newer semver releases (no more commit-SHA popup spam on CI/docs commits); added `2m` `CacheTTL`, CDN lag guard, `LF_*` env stripping on `Exec`, and `LF_UPDATE_DISABLED`.
  - Added `colima` detection/auto-start, `compose_cmd()` (`docker-compose` / `podman-compose` fallback), tag-safe `lf update` with `validate_banks.py` rollback, `scripts/register-protocol.sh` (`linux-forge://update`), `lf setup-updater`, `lf status`, and `lf logs`.
  - Fixed `uninstall.sh` / `uninstall.ps1` to tear down `deploy/topology/docker-compose.yml` (now labeled `com.linux-forge.managed=true`) and remove registered protocol handlers.
- **GitHub PR Protection, Auto-Sync & CI Hardening:**
  - Added `.github/CODEOWNERS`, `.github/PULL_REQUEST_TEMPLATE.md`, `.github/ISSUE_TEMPLATE/lab_bug.md`, and `.github/workflows/sync-dev.yml` (with `workflow_run` trigger on `nightly-pages.yml`).
  - Hardened `ci.yml` (`permissions: contents: read`, `pull_request: [main, master, dev]`, `npx tsc --noEmit`, Go WASM compile check).
  - Enabled `main` branch protection, `dev` ruleset `#31080001`, and `all_external_contributors` fork PR approval.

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
