# [Post-Deploy Regression] SSSD Domain Profile: db (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: db (sssd)** (`IA152`).

- **Host / File:** `/etc/sssd/conf.d/db.conf`
- **Expected baseline:** **`[domain/db.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/db.conf` without replacing the entire file with a stub.
- Restore **`[domain/db.internal]`** and confirm the configuration parses cleanly.
