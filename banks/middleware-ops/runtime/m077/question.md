# [Post-Deploy Regression] Raise Open File Limits for postgres

Following the latest release window, canary verification caught a regression on **Raise Open File Limits for postgres** (`M077`).

- **Host / File:** `/etc/security/limits.d/pg.conf`
- **Expected baseline:** **`postgres soft nofile 65536`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/security/limits.d/pg.conf` without replacing the entire file with a stub.
- Restore **`postgres soft nofile 65536`** and confirm the configuration parses cleanly.
