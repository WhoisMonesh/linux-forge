# [Post-Deploy Regression] Squid ACL Policy: job (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: job (squid)** (`ED179`).

- **Host / File:** `/etc/squid/conf.d/job.conf`
- **Expected baseline:** **`allow_job`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/job.conf` without replacing the entire file with a stub.
- Restore **`allow_job`** and confirm the configuration parses cleanly.
