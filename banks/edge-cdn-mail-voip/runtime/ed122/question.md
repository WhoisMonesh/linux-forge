# [Post-Deploy Regression] Dovecot Mailbox Config: map (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: map (dovecot)** (`ED122`).

- **Host / File:** `/etc/dovecot/conf.d/90-map.conf`
- **Expected baseline:** **`namespace map`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-map.conf` without replacing the entire file with a stub.
- Restore **`namespace map`** and confirm the configuration parses cleanly.
