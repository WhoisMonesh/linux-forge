# [Post-Deploy Regression] Squid ACL Policy: meta (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: meta (squid)** (`ED186`).

- **Host / File:** `/etc/squid/conf.d/meta.conf`
- **Expected baseline:** **`allow_meta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/meta.conf` without replacing the entire file with a stub.
- Restore **`allow_meta`** and confirm the configuration parses cleanly.
