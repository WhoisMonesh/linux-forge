# [Post-Deploy Regression] On-Call Incident Runbook: boot (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: boot (runbook)** (`SR199`).

- **Host / File:** `/opt/sre/runbooks/boot.md`
- **Expected baseline:** **`Runbook: boot`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/boot.md` without replacing the entire file with a stub.
- Restore **`Runbook: boot`** and confirm the configuration parses cleanly.
