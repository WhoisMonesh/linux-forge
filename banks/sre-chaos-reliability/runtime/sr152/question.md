# [Post-Deploy Regression] Error Budget Policy: db (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: db (slo)** (`SR152`).

- **Host / File:** `/opt/sre/budgets/db.yaml`
- **Expected baseline:** **`service: db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/db.yaml` without replacing the entire file with a stub.
- Restore **`service: db`** and confirm the configuration parses cleanly.
