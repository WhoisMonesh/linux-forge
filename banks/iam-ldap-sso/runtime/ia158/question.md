# [Post-Deploy Regression] SSSD Domain Profile: exp (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: exp (sssd)** (`IA158`).

- **Host / File:** `/etc/sssd/conf.d/exp.conf`
- **Expected baseline:** **`[domain/exp.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/exp.conf` without replacing the entire file with a stub.
- Restore **`[domain/exp.internal]`** and confirm the configuration parses cleanly.
