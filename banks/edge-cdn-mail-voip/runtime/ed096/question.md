# [Post-Deploy Regression] Dovecot Mailbox Config: exp (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: exp (dovecot)** (`ED096`).

- **Host / File:** `/etc/dovecot/conf.d/90-exp.conf`
- **Expected baseline:** **`namespace exp`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-exp.conf` without replacing the entire file with a stub.
- Restore **`namespace exp`** and confirm the configuration parses cleanly.
