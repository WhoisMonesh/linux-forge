# [Post-Deploy Regression] Error Budget Policy: etl (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: etl (slo)** (`SR156`).

- **Host / File:** `/opt/sre/budgets/etl.yaml`
- **Expected baseline:** **`service: etl`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/etl.yaml` without replacing the entire file with a stub.
- Restore **`service: etl`** and confirm the configuration parses cleanly.
