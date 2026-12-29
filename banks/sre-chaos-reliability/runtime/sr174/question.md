# [Post-Deploy Regression] Error Budget Policy: iam (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: iam (slo)** (`SR174`).

- **Host / File:** `/opt/sre/budgets/iam.yaml`
- **Expected baseline:** **`service: iam`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/iam.yaml` without replacing the entire file with a stub.
- Restore **`service: iam`** and confirm the configuration parses cleanly.
