# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: dns (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: dns (tmpfiles)** (`RH215`).

- **Host / File:** `/etc/tmpfiles.d/dns.conf`
- **Expected baseline:** **`/run/dns`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/dns.conf` without replacing the entire file with a stub.
- Restore **`/run/dns`** and confirm the configuration parses cleanly.
