# [Post-Deploy Regression] Dovecot Mailbox Config: bill (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: bill (dovecot)** (`ED073`).

- **Host / File:** `/etc/dovecot/conf.d/90-bill.conf`
- **Expected baseline:** **`namespace bill`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-bill.conf` without replacing the entire file with a stub.
- Restore **`namespace bill`** and confirm the configuration parses cleanly.
