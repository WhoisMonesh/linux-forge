# [Post-Deploy Regression] On-Call Incident Runbook: adm (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: adm (runbook)** (`SR188`).

- **Host / File:** `/opt/sre/runbooks/adm.md`
- **Expected baseline:** **`Runbook: adm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/adm.md` without replacing the entire file with a stub.
- Restore **`Runbook: adm`** and confirm the configuration parses cleanly.
