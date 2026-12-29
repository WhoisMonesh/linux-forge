# [Post-Deploy Regression] Samba Share Block: auth (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: auth (smb)** (`ST193`).

- **Host / File:** `/etc/samba/conf.d/auth.conf`
- **Expected baseline:** **`path = /srv/smb/auth`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/auth.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/auth`** and confirm the configuration parses cleanly.
