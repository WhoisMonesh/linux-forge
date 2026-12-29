# [Post-Deploy Regression] Postfix Transport Map: flow (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: flow (postfix)** (`ED039`).

- **Host / File:** `/etc/postfix/maps/flow.cf`
- **Expected baseline:** **`flow.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/flow.cf` without replacing the entire file with a stub.
- Restore **`flow.corp.internal`** and confirm the configuration parses cleanly.
