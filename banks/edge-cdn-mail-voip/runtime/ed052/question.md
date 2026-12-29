# [Post-Deploy Regression] Postfix Transport Map: img (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: img (postfix)** (`ED052`).

- **Host / File:** `/etc/postfix/maps/img.cf`
- **Expected baseline:** **`img.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/img.cf` without replacing the entire file with a stub.
- Restore **`img.corp.internal`** and confirm the configuration parses cleanly.
