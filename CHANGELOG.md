# Changelog

All notable changes to **linux-forge** are documented in this file.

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
