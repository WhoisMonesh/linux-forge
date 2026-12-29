# [Post-Deploy Regression] Error Budget Policy: dns (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: dns (slo)** (`SR153`).

- **Host / File:** `/opt/sre/budgets/dns.yaml`
- **Expected baseline:** **`service: dns`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/dns.yaml` without replacing the entire file with a stub.
- Restore **`service: dns`** and confirm the configuration parses cleanly.
