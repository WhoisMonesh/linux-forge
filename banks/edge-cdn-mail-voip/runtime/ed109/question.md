# [Post-Deploy Regression] Dovecot Mailbox Config: ha (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: ha (dovecot)** (`ED109`).

- **Host / File:** `/etc/dovecot/conf.d/90-ha.conf`
- **Expected baseline:** **`namespace ha`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-ha.conf` without replacing the entire file with a stub.
- Restore **`namespace ha`** and confirm the configuration parses cleanly.
