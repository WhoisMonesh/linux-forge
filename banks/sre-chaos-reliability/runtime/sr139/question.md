# [Post-Deploy Regression] Error Budget Policy: cache (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: cache (slo)** (`SR139`).

- **Host / File:** `/opt/sre/budgets/cache.yaml`
- **Expected baseline:** **`service: cache`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/cache.yaml` without replacing the entire file with a stub.
- Restore **`service: cache`** and confirm the configuration parses cleanly.
