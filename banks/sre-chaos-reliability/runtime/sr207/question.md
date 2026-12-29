# [Post-Deploy Regression] On-Call Incident Runbook: ci (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: ci (runbook)** (`SR207`).

- **Host / File:** `/opt/sre/runbooks/ci.md`
- **Expected baseline:** **`Runbook: ci`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/ci.md` without replacing the entire file with a stub.
- Restore **`Runbook: ci`** and confirm the configuration parses cleanly.
