# [Post-Deploy Regression] Postfix Transport Map: etl (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: etl (postfix)** (`ED032`).

- **Host / File:** `/etc/postfix/maps/etl.cf`
- **Expected baseline:** **`etl.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/etl.cf` without replacing the entire file with a stub.
- Restore **`etl.corp.internal`** and confirm the configuration parses cleanly.
