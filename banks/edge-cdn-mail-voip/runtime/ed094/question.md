# [Post-Deploy Regression] Dovecot Mailbox Config: etl (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: etl (dovecot)** (`ED094`).

- **Host / File:** `/etc/dovecot/conf.d/90-etl.conf`
- **Expected baseline:** **`namespace etl`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-etl.conf` without replacing the entire file with a stub.
- Restore **`namespace etl`** and confirm the configuration parses cleanly.
