# [Post-Deploy Regression] Dovecot Mailbox Config: form (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: form (dovecot)** (`ED102`).

- **Host / File:** `/etc/dovecot/conf.d/90-form.conf`
- **Expected baseline:** **`namespace form`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-form.conf` without replacing the entire file with a stub.
- Restore **`namespace form`** and confirm the configuration parses cleanly.
