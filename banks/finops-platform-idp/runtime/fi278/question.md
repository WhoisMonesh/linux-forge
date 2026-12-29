# [Post-Deploy Regression] FinOps Budget Policy: docs (finops)

Following the latest release window, canary verification caught a regression on **FinOps Budget Policy: docs (finops)** (`FI278`).

- **Host / File:** `/opt/idp/finops/docs.yaml`
- **Expected baseline:** **`team: docs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/finops/docs.yaml` without replacing the entire file with a stub.
- Restore **`team: docs`** and confirm the configuration parses cleanly.
