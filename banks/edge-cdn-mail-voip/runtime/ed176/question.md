# [Post-Deploy Regression] Squid ACL Policy: img (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: img (squid)** (`ED176`).

- **Host / File:** `/etc/squid/conf.d/img.conf`
- **Expected baseline:** **`allow_img`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/img.conf` without replacing the entire file with a stub.
- Restore **`allow_img`** and confirm the configuration parses cleanly.
