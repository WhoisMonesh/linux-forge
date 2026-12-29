# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: docs (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: docs (tmpfiles)** (`RH216`).

- **Host / File:** `/etc/tmpfiles.d/docs.conf`
- **Expected baseline:** **`/run/docs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/docs.conf` without replacing the entire file with a stub.
- Restore **`/run/docs`** and confirm the configuration parses cleanly.
