# [Post-Deploy Regression] Squid ACL Policy: hr (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: hr (squid)** (`ED173`).

- **Host / File:** `/etc/squid/conf.d/hr.conf`
- **Expected baseline:** **`allow_hr`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/hr.conf` without replacing the entire file with a stub.
- Restore **`allow_hr`** and confirm the configuration parses cleanly.
