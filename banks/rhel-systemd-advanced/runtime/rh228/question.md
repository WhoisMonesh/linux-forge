# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: geo (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: geo (tmpfiles)** (`RH228`).

- **Host / File:** `/etc/tmpfiles.d/geo.conf`
- **Expected baseline:** **`/run/geo`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/geo.conf` without replacing the entire file with a stub.
- Restore **`/run/geo`** and confirm the configuration parses cleanly.
