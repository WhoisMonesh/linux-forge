# [Post-Deploy Regression] Postfix Transport Map: exp (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: exp (postfix)** (`ED034`).

- **Host / File:** `/etc/postfix/maps/exp.cf`
- **Expected baseline:** **`exp.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/exp.cf` without replacing the entire file with a stub.
- Restore **`exp.corp.internal`** and confirm the configuration parses cleanly.
