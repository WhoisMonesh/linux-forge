# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: acct (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: acct (tmpfiles)** (`RH187`).

- **Host / File:** `/etc/tmpfiles.d/acct.conf`
- **Expected baseline:** **`/run/acct`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/acct.conf` without replacing the entire file with a stub.
- Restore **`/run/acct`** and confirm the configuration parses cleanly.
