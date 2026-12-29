# [Post-Deploy Regression] Postfix Transport Map: alert (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: alert (postfix)** (`ED003`).

- **Host / File:** `/etc/postfix/maps/alert.cf`
- **Expected baseline:** **`alert.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/alert.cf` without replacing the entire file with a stub.
- Restore **`alert.corp.internal`** and confirm the configuration parses cleanly.
