# [Post-Deploy Regression] SSSD Domain Profile: flag (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: flag (sssd)** (`IA162`).

- **Host / File:** `/etc/sssd/conf.d/flag.conf`
- **Expected baseline:** **`[domain/flag.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/flag.conf` without replacing the entire file with a stub.
- Restore **`[domain/flag.internal]`** and confirm the configuration parses cleanly.
