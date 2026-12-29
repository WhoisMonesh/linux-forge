# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: alert (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: alert (tmpfiles)** (`RH189`).

- **Host / File:** `/etc/tmpfiles.d/alert.conf`
- **Expected baseline:** **`/run/alert`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/alert.conf` without replacing the entire file with a stub.
- Restore **`/run/alert`** and confirm the configuration parses cleanly.
