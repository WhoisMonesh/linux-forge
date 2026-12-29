# [Post-Deploy Regression] Dovecot Mailbox Config: gw (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: gw (dovecot)** (`ED108`).

- **Host / File:** `/etc/dovecot/conf.d/90-gw.conf`
- **Expected baseline:** **`namespace gw`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-gw.conf` without replacing the entire file with a stub.
- Restore **`namespace gw`** and confirm the configuration parses cleanly.
