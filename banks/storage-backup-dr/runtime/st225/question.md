# [Post-Deploy Regression] Samba Share Block: flow (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: flow (smb)** (`ST225`).

- **Host / File:** `/etc/samba/conf.d/flow.conf`
- **Expected baseline:** **`path = /srv/smb/flow`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/flow.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/flow`** and confirm the configuration parses cleanly.
