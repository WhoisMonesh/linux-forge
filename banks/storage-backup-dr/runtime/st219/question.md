# [Post-Deploy Regression] Samba Share Block: evt (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: evt (smb)** (`ST219`).

- **Host / File:** `/etc/samba/conf.d/evt.conf`
- **Expected baseline:** **`path = /srv/smb/evt`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/evt.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/evt`** and confirm the configuration parses cleanly.
