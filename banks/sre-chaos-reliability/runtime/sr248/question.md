# [Post-Deploy Regression] On-Call Incident Runbook: meta (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: meta (runbook)** (`SR248`).

- **Host / File:** `/opt/sre/runbooks/meta.md`
- **Expected baseline:** **`Runbook: meta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/meta.md` without replacing the entire file with a stub.
- Restore **`Runbook: meta`** and confirm the configuration parses cleanly.
