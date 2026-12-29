# [Post-Deploy Regression] Postfix Transport Map: core (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: core (postfix)** (`ED024`).

- **Host / File:** `/etc/postfix/maps/core.cf`
- **Expected baseline:** **`core.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/core.cf` without replacing the entire file with a stub.
- Restore **`core.corp.internal`** and confirm the configuration parses cleanly.
