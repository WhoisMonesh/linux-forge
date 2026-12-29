# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for granite

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for granite** (`CL272`).

- **Host / File:** `/opt/cloud/cloud-init/granite.yaml`
- **Expected baseline:** **`hostname: granite-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/granite.yaml` without replacing the entire file with a stub.
- Restore **`hostname: granite-node`** and confirm the configuration parses cleanly.
