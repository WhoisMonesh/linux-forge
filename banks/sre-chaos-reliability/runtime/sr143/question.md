# [Post-Deploy Regression] Error Budget Policy: cert (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: cert (slo)** (`SR143`).

- **Host / File:** `/opt/sre/budgets/cert.yaml`
- **Expected baseline:** **`service: cert`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/cert.yaml` without replacing the entire file with a stub.
- Restore **`service: cert`** and confirm the configuration parses cleanly.
