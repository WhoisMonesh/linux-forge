# [Post-Deploy Regression] FinOps Budget Policy: db (finops)

Following the latest release window, canary verification caught a regression on **FinOps Budget Policy: db (finops)** (`FI276`).

- **Host / File:** `/opt/idp/finops/db.yaml`
- **Expected baseline:** **`team: db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/finops/db.yaml` without replacing the entire file with a stub.
- Restore **`team: db`** and confirm the configuration parses cleanly.
