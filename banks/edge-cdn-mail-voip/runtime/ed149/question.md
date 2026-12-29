# [Post-Deploy Regression] Squid ACL Policy: crm (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: crm (squid)** (`ED149`).

- **Host / File:** `/etc/squid/conf.d/crm.conf`
- **Expected baseline:** **`allow_crm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/crm.conf` without replacing the entire file with a stub.
- Restore **`allow_crm`** and confirm the configuration parses cleanly.
