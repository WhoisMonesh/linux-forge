# [Post-Deploy Regression] FinOps Budget Policy: form (finops)

Following the latest release window, canary verification caught a regression on **FinOps Budget Policy: form (finops)** (`FI288`).

- **Host / File:** `/opt/idp/finops/form.yaml`
- **Expected baseline:** **`team: form`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/finops/form.yaml` without replacing the entire file with a stub.
- Restore **`team: form`** and confirm the configuration parses cleanly.
