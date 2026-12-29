# [Post-Deploy Regression] Postfix Transport Map: file (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: file (postfix)** (`ED036`).

- **Host / File:** `/etc/postfix/maps/file.cf`
- **Expected baseline:** **`file.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/file.cf` without replacing the entire file with a stub.
- Restore **`file.corp.internal`** and confirm the configuration parses cleanly.
