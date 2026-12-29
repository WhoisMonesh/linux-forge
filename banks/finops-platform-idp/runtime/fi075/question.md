# [Post-Deploy Regression] Crossplane Resource Claim: boot (xplane)

Following the latest release window, canary verification caught a regression on **Crossplane Resource Claim: boot (xplane)** (`FI075`).

- **Host / File:** `/opt/idp/crossplane/boot.yaml`
- **Expected baseline:** **`name: boot-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/crossplane/boot.yaml` without replacing the entire file with a stub.
- Restore **`name: boot-db`** and confirm the configuration parses cleanly.
