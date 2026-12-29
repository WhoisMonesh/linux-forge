# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for lunar

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for lunar** (`CL285`).

- **Host / File:** `/opt/cloud/cloud-init/lunar.yaml`
- **Expected baseline:** **`hostname: lunar-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/lunar.yaml` without replacing the entire file with a stub.
- Restore **`hostname: lunar-node`** and confirm the configuration parses cleanly.
