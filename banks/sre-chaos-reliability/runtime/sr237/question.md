# [Post-Deploy Regression] On-Call Incident Runbook: idx (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: idx (runbook)** (`SR237`).

- **Host / File:** `/opt/sre/runbooks/idx.md`
- **Expected baseline:** **`Runbook: idx`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/idx.md` without replacing the entire file with a stub.
- Restore **`Runbook: idx`** and confirm the configuration parses cleanly.
