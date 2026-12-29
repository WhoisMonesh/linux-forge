# [Post-Deploy Regression] Postfix Transport Map: data (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: data (postfix)** (`ED027`).

- **Host / File:** `/etc/postfix/maps/data.cf`
- **Expected baseline:** **`data.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/data.cf` without replacing the entire file with a stub.
- Restore **`data.corp.internal`** and confirm the configuration parses cleanly.
