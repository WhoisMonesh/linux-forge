# [Post-Deploy Regression] On-Call Incident Runbook: exp (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: exp (runbook)** (`SR220`).

- **Host / File:** `/opt/sre/runbooks/exp.md`
- **Expected baseline:** **`Runbook: exp`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/exp.md` without replacing the entire file with a stub.
- Restore **`Runbook: exp`** and confirm the configuration parses cleanly.
