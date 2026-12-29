# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for bridge

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for bridge** (`CL252`).

- **Host / File:** `/opt/cloud/cloud-init/bridge.yaml`
- **Expected baseline:** **`hostname: bridge-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/bridge.yaml` without replacing the entire file with a stub.
- Restore **`hostname: bridge-node`** and confirm the configuration parses cleanly.
