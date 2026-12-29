# [Post-Deploy Regression] Error Budget Policy: mail (slo)

Following the latest release window, canary verification caught a regression on **Error Budget Policy: mail (slo)** (`SR183`).

- **Host / File:** `/opt/sre/budgets/mail.yaml`
- **Expected baseline:** **`service: mail`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/budgets/mail.yaml` without replacing the entire file with a stub.
- Restore **`service: mail`** and confirm the configuration parses cleanly.
