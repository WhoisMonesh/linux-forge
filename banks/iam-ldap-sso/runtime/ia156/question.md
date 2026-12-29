# [Post-Deploy Regression] SSSD Domain Profile: etl (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: etl (sssd)** (`IA156`).

- **Host / File:** `/etc/sssd/conf.d/etl.conf`
- **Expected baseline:** **`[domain/etl.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/etl.conf` without replacing the entire file with a stub.
- Restore **`[domain/etl.internal]`** and confirm the configuration parses cleanly.
