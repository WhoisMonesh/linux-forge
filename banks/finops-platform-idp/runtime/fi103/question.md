# [Post-Deploy Regression] Crossplane Resource Claim: fw (xplane)

Following the latest release window, canary verification caught a regression on **Crossplane Resource Claim: fw (xplane)** (`FI103`).

- **Host / File:** `/opt/idp/crossplane/fw.yaml`
- **Expected baseline:** **`name: fw-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/crossplane/fw.yaml` without replacing the entire file with a stub.
- Restore **`name: fw-db`** and confirm the configuration parses cleanly.
