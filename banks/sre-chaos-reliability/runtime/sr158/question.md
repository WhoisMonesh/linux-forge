# [Post-Deploy Regression] Error Budget Policy: exp (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: exp (slo)** (`SR158`).

- **Host / File:** `/opt/sre/budgets/exp.yaml`
- **Expected baseline:** **`service: exp`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/exp.yaml` without replacing the entire file with a stub.
- Restore **`service: exp`** and confirm the configuration parses cleanly.
