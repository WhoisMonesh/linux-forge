# [Post-Deploy Regression] Samba Share Block: fed (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: fed (smb)** (`ST221`).

- **Host / File:** `/etc/samba/conf.d/fed.conf`
- **Expected baseline:** **`path = /srv/smb/fed`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/fed.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/fed`** and confirm the configuration parses cleanly.
