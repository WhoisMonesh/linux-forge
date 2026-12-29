# [Post-Deploy Regression] FinOps Budget Policy: fed (finops)

Following the latest release window, canary verification caught a regression on **FinOps Budget Policy: fed (finops)** (`FI283`).

- **Host / File:** `/opt/idp/finops/fed.yaml`
- **Expected baseline:** **`team: fed`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/finops/fed.yaml` without replacing the entire file with a stub.
- Restore **`team: fed`** and confirm the configuration parses cleanly.
