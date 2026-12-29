# [Post-Deploy Regression] Cloud-Init Bootstrap User-Data for comet

Following the latest release window, canary verification caught a regression on **Cloud-Init Bootstrap User-Data for comet** (`CL258`).

- **Host / File:** `/opt/cloud/cloud-init/comet.yaml`
- **Expected baseline:** **`hostname: comet-node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/cloud-init/comet.yaml` without replacing the entire file with a stub.
- Restore **`hostname: comet-node`** and confirm the configuration parses cleanly.
