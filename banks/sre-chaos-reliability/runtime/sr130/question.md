# [Post-Deploy Regression] Error Budget Policy: arch (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: arch (slo)** (`SR130`).

- **Host / File:** `/opt/sre/budgets/arch.yaml`
- **Expected baseline:** **`service: arch`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/arch.yaml` without replacing the entire file with a stub.
- Restore **`service: arch`** and confirm the configuration parses cleanly.
