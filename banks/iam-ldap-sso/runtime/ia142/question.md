# [Post-Deploy Regression] SSSD Domain Profile: cdn (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: cdn (sssd)** (`IA142`).

- **Host / File:** `/etc/sssd/conf.d/cdn.conf`
- **Expected baseline:** **`[domain/cdn.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/cdn.conf` without replacing the entire file with a stub.
- Restore **`[domain/cdn.internal]`** and confirm the configuration parses cleanly.
