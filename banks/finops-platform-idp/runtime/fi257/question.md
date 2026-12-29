# [Post-Deploy Regression] FinOps Budget Policy: bak (finops)

Following the latest release window, canary verification caught a regression on **FinOps Budget Policy: bak (finops)** (`FI257`).

- **Host / File:** `/opt/idp/finops/bak.yaml`
- **Expected baseline:** **`team: bak`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/finops/bak.yaml` without replacing the entire file with a stub.
- Restore **`team: bak`** and confirm the configuration parses cleanly.
