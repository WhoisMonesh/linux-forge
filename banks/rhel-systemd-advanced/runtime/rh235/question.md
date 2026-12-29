# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: hr (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: hr (tmpfiles)** (`RH235`).

- **Host / File:** `/etc/tmpfiles.d/hr.conf`
- **Expected baseline:** **`/run/hr`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/hr.conf` without replacing the entire file with a stub.
- Restore **`/run/hr`** and confirm the configuration parses cleanly.
