# [Post-Deploy Regression] Samba Share Block: crm (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: crm (smb)** (`ST211`).

- **Host / File:** `/etc/samba/conf.d/crm.conf`
- **Expected baseline:** **`path = /srv/smb/crm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/crm.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/crm`** and confirm the configuration parses cleanly.
