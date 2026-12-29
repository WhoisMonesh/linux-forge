# [Post-Deploy Regression] Samba Share Block: bus (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: bus (smb)** (`ST200`).

- **Host / File:** `/etc/samba/conf.d/bus.conf`
- **Expected baseline:** **`path = /srv/smb/bus`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/bus.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/bus`** and confirm the configuration parses cleanly.
