# [Post-Deploy Regression] On-Call Incident Runbook: cache (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: cache (runbook)** (`SR201`).

- **Host / File:** `/opt/sre/runbooks/cache.md`
- **Expected baseline:** **`Runbook: cache`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/cache.md` without replacing the entire file with a stub.
- Restore **`Runbook: cache`** and confirm the configuration parses cleanly.
