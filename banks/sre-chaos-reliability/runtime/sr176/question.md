# [Post-Deploy Regression] Error Budget Policy: img (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: img (slo)** (`SR176`).

- **Host / File:** `/opt/sre/budgets/img.yaml`
- **Expected baseline:** **`service: img`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/img.yaml` without replacing the entire file with a stub.
- Restore **`service: img`** and confirm the configuration parses cleanly.
