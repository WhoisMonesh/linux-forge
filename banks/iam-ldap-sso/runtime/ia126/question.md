# [Post-Deploy Regression] SSSD Domain Profile: adm (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: adm (sssd)** (`IA126`).

- **Host / File:** `/etc/sssd/conf.d/adm.conf`
- **Expected baseline:** **`[domain/adm.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/adm.conf` without replacing the entire file with a stub.
- Restore **`[domain/adm.internal]`** and confirm the configuration parses cleanly.
