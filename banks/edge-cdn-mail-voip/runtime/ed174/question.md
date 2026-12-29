# [Post-Deploy Regression] Squid ACL Policy: iam (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: iam (squid)** (`ED174`).

- **Host / File:** `/etc/squid/conf.d/iam.conf`
- **Expected baseline:** **`allow_iam`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/iam.conf` without replacing the entire file with a stub.
- Restore **`allow_iam`** and confirm the configuration parses cleanly.
