# [Post-Deploy Regression] Dovecot Mailbox Config: img (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: img (dovecot)** (`ED114`).

- **Host / File:** `/etc/dovecot/conf.d/90-img.conf`
- **Expected baseline:** **`namespace img`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-img.conf` without replacing the entire file with a stub.
- Restore **`namespace img`** and confirm the configuration parses cleanly.
