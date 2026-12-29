# [Post-Deploy Regression] Crossplane Resource Claim: adm (xplane)

Following the latest release window, canary verification caught a regression on **Crossplane Resource Claim: adm (xplane)** (`FI064`).

- **Host / File:** `/opt/idp/crossplane/adm.yaml`
- **Expected baseline:** **`name: adm-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/crossplane/adm.yaml` without replacing the entire file with a stub.
- Restore **`name: adm-db`** and confirm the configuration parses cleanly.
