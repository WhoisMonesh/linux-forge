# [Post-Deploy Regression] Crossplane Resource Claim: map (xplane)

Following the latest release window, canary verification caught a regression on **Crossplane Resource Claim: map (xplane)** (`FI122`).

- **Host / File:** `/opt/idp/crossplane/map.yaml`
- **Expected baseline:** **`name: map-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/crossplane/map.yaml` without replacing the entire file with a stub.
- Restore **`name: map-db`** and confirm the configuration parses cleanly.
