# [Post-Deploy Regression] SSSD Domain Profile: log (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: log (sssd)** (`IA182`).

- **Host / File:** `/etc/sssd/conf.d/log.conf`
- **Expected baseline:** **`[domain/log.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/log.conf` without replacing the entire file with a stub.
- Restore **`[domain/log.internal]`** and confirm the configuration parses cleanly.
