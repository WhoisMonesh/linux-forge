# [Post-Deploy Regression] FinOps Budget Policy: gw (finops)

Following the latest release window, canary verification caught a regression on **FinOps Budget Policy: gw (finops)** (`FI294`).

- **Host / File:** `/opt/idp/finops/gw.yaml`
- **Expected baseline:** **`team: gw`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/finops/gw.yaml` without replacing the entire file with a stub.
- Restore **`team: gw`** and confirm the configuration parses cleanly.
