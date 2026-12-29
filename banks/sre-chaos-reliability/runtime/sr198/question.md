# [Post-Deploy Regression] On-Call Incident Runbook: blob (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: blob (runbook)** (`SR198`).

- **Host / File:** `/opt/sre/runbooks/blob.md`
- **Expected baseline:** **`Runbook: blob`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/blob.md` without replacing the entire file with a stub.
- Restore **`Runbook: blob`** and confirm the configuration parses cleanly.
