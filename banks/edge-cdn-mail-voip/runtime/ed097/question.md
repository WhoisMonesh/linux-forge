# [Post-Deploy Regression] Dovecot Mailbox Config: fed (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: fed (dovecot)** (`ED097`).

- **Host / File:** `/etc/dovecot/conf.d/90-fed.conf`
- **Expected baseline:** **`namespace fed`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-fed.conf` without replacing the entire file with a stub.
- Restore **`namespace fed`** and confirm the configuration parses cleanly.
