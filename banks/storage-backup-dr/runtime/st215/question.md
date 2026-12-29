# [Post-Deploy Regression] Samba Share Block: dns (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: dns (smb)** (`ST215`).

- **Host / File:** `/etc/samba/conf.d/dns.conf`
- **Expected baseline:** **`path = /srv/smb/dns`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/dns.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/dns`** and confirm the configuration parses cleanly.
