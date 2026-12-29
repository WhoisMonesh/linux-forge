# [Post-Deploy Regression] Squid ACL Policy: calc (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: calc (squid)** (`ED140`).

- **Host / File:** `/etc/squid/conf.d/calc.conf`
- **Expected baseline:** **`allow_calc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/calc.conf` without replacing the entire file with a stub.
- Restore **`allow_calc`** and confirm the configuration parses cleanly.
