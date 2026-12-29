# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for jet

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for jet** (`CL278`).

- **Host / File:** `/opt/cloud/cloud-init/jet.yaml`
- **Expected baseline:** **`hostname: jet-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/jet.yaml` without replacing the entire file with a stub.
- Restore **`hostname: jet-node`** and confirm the configuration parses cleanly.
