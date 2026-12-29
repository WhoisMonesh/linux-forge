# [Post-Deploy Regression] Error Budget Policy: crm (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: crm (slo)** (`SR149`).

- **Host / File:** `/opt/sre/budgets/crm.yaml`
- **Expected baseline:** **`service: crm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/crm.yaml` without replacing the entire file with a stub.
- Restore **`service: crm`** and confirm the configuration parses cleanly.
