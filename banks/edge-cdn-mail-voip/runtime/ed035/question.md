# [Post-Deploy Regression] Postfix Transport Map: fed (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: fed (postfix)** (`ED035`).

- **Host / File:** `/etc/postfix/maps/fed.cf`
- **Expected baseline:** **`fed.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/fed.cf` without replacing the entire file with a stub.
- Restore **`fed.corp.internal`** and confirm the configuration parses cleanly.
