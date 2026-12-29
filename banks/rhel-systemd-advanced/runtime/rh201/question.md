# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: cache (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: cache (tmpfiles)** (`RH201`).

- **Host / File:** `/etc/tmpfiles.d/cache.conf`
- **Expected baseline:** **`/run/cache`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/cache.conf` without replacing the entire file with a stub.
- Restore **`/run/cache`** and confirm the configuration parses cleanly.
