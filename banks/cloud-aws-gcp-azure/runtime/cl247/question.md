# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for theta

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for theta** (`CL247`).

- **Host / File:** `/opt/cloud/cloud-init/theta.yaml`
- **Expected baseline:** **`hostname: theta-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/theta.yaml` without replacing the entire file with a stub.
- Restore **`hostname: theta-node`** and confirm the configuration parses cleanly.
