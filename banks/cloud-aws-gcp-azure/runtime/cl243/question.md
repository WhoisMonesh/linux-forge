# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for gamma

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for gamma** (`CL243`).

- **Host / File:** `/opt/cloud/cloud-init/gamma.yaml`
- **Expected baseline:** **`hostname: gamma-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/gamma.yaml` without replacing the entire file with a stub.
- Restore **`hostname: gamma-node`** and confirm the configuration parses cleanly.
