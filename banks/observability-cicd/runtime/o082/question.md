# [Post-Deploy Regression] Define SRE SLO Document: backup-rpo

Following the latest release window, canary verification caught a regression on **Define SRE SLO Document: backup-rpo** (`O082`).

- **Host / File:** `/opt/sre/slos/backup-rpo.md`
- **Expected baseline:** **`5m`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/slos/backup-rpo.md` without replacing the entire file with a stub.
- Restore **`5m`** and confirm the configuration parses cleanly.
