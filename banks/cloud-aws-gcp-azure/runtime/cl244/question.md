# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for delta

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for delta** (`CL244`).

- **Host / File:** `/opt/cloud/cloud-init/delta.yaml`
- **Expected baseline:** **`hostname: delta-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/delta.yaml` without replacing the entire file with a stub.
- Restore **`hostname: delta-node`** and confirm the configuration parses cleanly.
