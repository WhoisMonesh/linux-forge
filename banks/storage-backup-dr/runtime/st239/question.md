# [Post-Deploy Regression] Samba Share Block: ing (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: ing (smb)** (`ST239`).

- **Host / File:** `/etc/samba/conf.d/ing.conf`
- **Expected baseline:** **`path = /srv/smb/ing`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/ing.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/ing`** and confirm the configuration parses cleanly.
