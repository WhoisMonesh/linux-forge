# [Post-Deploy Regression] SSSD Domain Profile: form (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: form (sssd)** (`IA164`).

- **Host / File:** `/etc/sssd/conf.d/form.conf`
- **Expected baseline:** **`[domain/form.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/form.conf` without replacing the entire file with a stub.
- Restore **`[domain/form.internal]`** and confirm the configuration parses cleanly.
