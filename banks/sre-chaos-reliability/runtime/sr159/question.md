# [Post-Deploy Regression] Error Budget Policy: fed (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: fed (slo)** (`SR159`).

- **Host / File:** `/opt/sre/budgets/fed.yaml`
- **Expected baseline:** **`service: fed`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/fed.yaml` without replacing the entire file with a stub.
- Restore **`service: fed`** and confirm the configuration parses cleanly.
