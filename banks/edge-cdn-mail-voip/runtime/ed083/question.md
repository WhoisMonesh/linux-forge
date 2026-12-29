# [Post-Deploy Regression] Dovecot Mailbox Config: ci (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: ci (dovecot)** (`ED083`).

- **Host / File:** `/etc/dovecot/conf.d/90-ci.conf`
- **Expected baseline:** **`namespace ci`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-ci.conf` without replacing the entire file with a stub.
- Restore **`namespace ci`** and confirm the configuration parses cleanly.
