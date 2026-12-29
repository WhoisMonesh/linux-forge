# [Post-Deploy Regression] SSSD Domain Profile: alert (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: alert (sssd)** (`IA127`).

- **Host / File:** `/etc/sssd/conf.d/alert.conf`
- **Expected baseline:** **`[domain/alert.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/alert.conf` without replacing the entire file with a stub.
- Restore **`[domain/alert.internal]`** and confirm the configuration parses cleanly.
