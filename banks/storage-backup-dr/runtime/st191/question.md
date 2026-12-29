# [Post-Deploy Regression] Samba Share Block: app (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: app (smb)** (`ST191`).

- **Host / File:** `/etc/samba/conf.d/app.conf`
- **Expected baseline:** **`path = /srv/smb/app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/app.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/app`** and confirm the configuration parses cleanly.
