# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: bus (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: bus (tmpfiles)** (`RH200`).

- **Host / File:** `/etc/tmpfiles.d/bus.conf`
- **Expected baseline:** **`/run/bus`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/bus.conf` without replacing the entire file with a stub.
- Restore **`/run/bus`** and confirm the configuration parses cleanly.
