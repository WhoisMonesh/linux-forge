# [Post-Deploy Regression] Postfix Transport Map: mail (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: mail (postfix)** (`ED059`).

- **Host / File:** `/etc/postfix/maps/mail.cf`
- **Expected baseline:** **`mail.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/mail.cf` without replacing the entire file with a stub.
- Restore **`mail.corp.internal`** and confirm the configuration parses cleanly.
