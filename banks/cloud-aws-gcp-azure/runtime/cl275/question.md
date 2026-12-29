# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for horizon

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for horizon** (`CL275`).

- **Host / File:** `/opt/cloud/cloud-init/horizon.yaml`
- **Expected baseline:** **`hostname: horizon-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/horizon.yaml` without replacing the entire file with a stub.
- Restore **`hostname: horizon-node`** and confirm the configuration parses cleanly.
