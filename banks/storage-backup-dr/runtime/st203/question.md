# [Post-Deploy Regression] Samba Share Block: cart (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: cart (smb)** (`ST203`).

- **Host / File:** `/etc/samba/conf.d/cart.conf`
- **Expected baseline:** **`path = /srv/smb/cart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/cart.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/cart`** and confirm the configuration parses cleanly.
