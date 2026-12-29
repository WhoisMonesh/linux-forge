# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: map (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: map (tmpfiles)** (`RH246`).

- **Host / File:** `/etc/tmpfiles.d/map.conf`
- **Expected baseline:** **`/run/map`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/map.conf` without replacing the entire file with a stub.
- Restore **`/run/map`** and confirm the configuration parses cleanly.
