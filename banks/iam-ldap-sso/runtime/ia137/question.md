# [Post-Deploy Regression] SSSD Domain Profile: boot (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: boot (sssd)** (`IA137`).

- **Host / File:** `/etc/sssd/conf.d/boot.conf`
- **Expected baseline:** **`[domain/boot.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/boot.conf` without replacing the entire file with a stub.
- Restore **`[domain/boot.internal]`** and confirm the configuration parses cleanly.
