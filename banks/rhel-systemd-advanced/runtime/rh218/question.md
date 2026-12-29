# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: etl (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: etl (tmpfiles)** (`RH218`).

- **Host / File:** `/etc/tmpfiles.d/etl.conf`
- **Expected baseline:** **`/run/etl`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/etl.conf` without replacing the entire file with a stub.
- Restore **`/run/etl`** and confirm the configuration parses cleanly.
