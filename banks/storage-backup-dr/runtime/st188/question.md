# [Post-Deploy Regression] Samba Share Block: adm (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: adm (smb)** (`ST188`).

- **Host / File:** `/etc/samba/conf.d/adm.conf`
- **Expected baseline:** **`path = /srv/smb/adm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/adm.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/adm`** and confirm the configuration parses cleanly.
