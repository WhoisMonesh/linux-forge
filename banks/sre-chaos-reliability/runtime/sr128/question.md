# [Post-Deploy Regression] Error Budget Policy: api (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: api (slo)** (`SR128`).

- **Host / File:** `/opt/sre/budgets/api.yaml`
- **Expected baseline:** **`service: api`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/api.yaml` without replacing the entire file with a stub.
- Restore **`service: api`** and confirm the configuration parses cleanly.
