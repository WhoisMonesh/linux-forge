# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for harbor

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for harbor** (`CL273`).

- **Host / File:** `/opt/cloud/cloud-init/harbor.yaml`
- **Expected baseline:** **`hostname: harbor-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/harbor.yaml` without replacing the entire file with a stub.
- Restore **`hostname: harbor-node`** and confirm the configuration parses cleanly.
