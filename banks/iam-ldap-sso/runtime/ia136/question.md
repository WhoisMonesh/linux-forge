# [Post-Deploy Regression] SSSD Domain Profile: blob (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: blob (sssd)** (`IA136`).

- **Host / File:** `/etc/sssd/conf.d/blob.conf`
- **Expected baseline:** **`[domain/blob.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/blob.conf` without replacing the entire file with a stub.
- Restore **`[domain/blob.internal]`** and confirm the configuration parses cleanly.
