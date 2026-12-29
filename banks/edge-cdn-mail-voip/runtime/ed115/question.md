# [Post-Deploy Regression] Dovecot Mailbox Config: ing (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: ing (dovecot)** (`ED115`).

- **Host / File:** `/etc/dovecot/conf.d/90-ing.conf`
- **Expected baseline:** **`namespace ing`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-ing.conf` without replacing the entire file with a stub.
- Restore **`namespace ing`** and confirm the configuration parses cleanly.
