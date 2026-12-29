# [Post-Deploy Regression] Postfix Transport Map: job (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: job (postfix)** (`ED055`).

- **Host / File:** `/etc/postfix/maps/job.cf`
- **Expected baseline:** **`job.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/job.cf` without replacing the entire file with a stub.
- Restore **`job.corp.internal`** and confirm the configuration parses cleanly.
