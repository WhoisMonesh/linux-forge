# [Post-Deploy Regression] Crossplane Resource Claim: bak (xplane)

Following the latest release window, canary verification caught a regression on **Crossplane Resource Claim: bak (xplane)** (`FI071`).

- **Host / File:** `/opt/idp/crossplane/bak.yaml`
- **Expected baseline:** **`name: bak-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/crossplane/bak.yaml` without replacing the entire file with a stub.
- Restore **`name: bak-db`** and confirm the configuration parses cleanly.
