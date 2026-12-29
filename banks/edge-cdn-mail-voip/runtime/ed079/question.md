# [Post-Deploy Regression] Dovecot Mailbox Config: cart (dovecot)

Following the latest release window, canary verification caught a regression on **Dovecot Mailbox Config: cart (dovecot)** (`ED079`).

- **Host / File:** `/etc/dovecot/conf.d/90-cart.conf`
- **Expected baseline:** **`namespace cart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/dovecot/conf.d/90-cart.conf` without replacing the entire file with a stub.
- Restore **`namespace cart`** and confirm the configuration parses cleanly.
