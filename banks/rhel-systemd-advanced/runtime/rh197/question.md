# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: bill (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: bill (tmpfiles)** (`RH197`).

- **Host / File:** `/etc/tmpfiles.d/bill.conf`
- **Expected baseline:** **`/run/bill`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/bill.conf` without replacing the entire file with a stub.
- Restore **`/run/bill`** and confirm the configuration parses cleanly.
