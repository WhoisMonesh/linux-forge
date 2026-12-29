# [Post-Deploy Regression] SSSD Domain Profile: cron (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: cron (sssd)** (`IA150`).

- **Host / File:** `/etc/sssd/conf.d/cron.conf`
- **Expected baseline:** **`[domain/cron.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/cron.conf` without replacing the entire file with a stub.
- Restore **`[domain/cron.internal]`** and confirm the configuration parses cleanly.
