# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for edge

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for edge** (`CL263`).

- **Host / File:** `/opt/cloud/cloud-init/edge.yaml`
- **Expected baseline:** **`hostname: edge-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/edge.yaml` without replacing the entire file with a stub.
- Restore **`hostname: edge-node`** and confirm the configuration parses cleanly.
