# [Post-Deploy Regression] Samba Share Block: hook (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: hook (smb)** (`ST234`).

- **Host / File:** `/etc/samba/conf.d/hook.conf`
- **Expected baseline:** **`path = /srv/smb/hook`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/hook.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/hook`** and confirm the configuration parses cleanly.
