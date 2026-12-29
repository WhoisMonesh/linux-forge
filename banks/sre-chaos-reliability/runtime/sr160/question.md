# [Post-Deploy Regression] Error Budget Policy: file (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: file (slo)** (`SR160`).

- **Host / File:** `/opt/sre/budgets/file.yaml`
- **Expected baseline:** **`service: file`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/file.yaml` without replacing the entire file with a stub.
- Restore **`service: file`** and confirm the configuration parses cleanly.
