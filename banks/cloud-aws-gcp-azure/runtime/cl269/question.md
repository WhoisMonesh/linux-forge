# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for frost

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for frost** (`CL269`).

- **Host / File:** `/opt/cloud/cloud-init/frost.yaml`
- **Expected baseline:** **`hostname: frost-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/frost.yaml` without replacing the entire file with a stub.
- Restore **`hostname: frost-node`** and confirm the configuration parses cleanly.
