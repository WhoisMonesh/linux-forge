# [Post-Deploy Regression] Postfix Transport Map: inv (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: inv (postfix)** (`ED054`).

- **Host / File:** `/etc/postfix/maps/inv.cf`
- **Expected baseline:** **`inv.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/inv.cf` without replacing the entire file with a stub.
- Restore **`inv.corp.internal`** and confirm the configuration parses cleanly.
