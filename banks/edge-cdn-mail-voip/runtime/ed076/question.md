# [Post-Deploy Regression] Dovecot Mailbox Config: bus (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: bus (dovecot)** (`ED076`).

- **Host / File:** `/etc/dovecot/conf.d/90-bus.conf`
- **Expected baseline:** **`namespace bus`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-bus.conf` without replacing the entire file with a stub.
- Restore **`namespace bus`** and confirm the configuration parses cleanly.
