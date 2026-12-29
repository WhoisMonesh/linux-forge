# [Post-Deploy Regression] Dovecot Mailbox Config: hook (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: hook (dovecot)** (`ED110`).

- **Host / File:** `/etc/dovecot/conf.d/90-hook.conf`
- **Expected baseline:** **`namespace hook`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-hook.conf` without replacing the entire file with a stub.
- Restore **`namespace hook`** and confirm the configuration parses cleanly.
