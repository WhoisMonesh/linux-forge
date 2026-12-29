# [Post-Deploy Regression] Postfix Transport Map: bak (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: bak (postfix)** (`ED009`).

- **Host / File:** `/etc/postfix/maps/bak.cf`
- **Expected baseline:** **`bak.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/bak.cf` without replacing the entire file with a stub.
- Restore **`bak.corp.internal`** and confirm the configuration parses cleanly.
