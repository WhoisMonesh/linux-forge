# [Post-Deploy Regression] Squid ACL Policy: form (squid)

Following the latest release window, canary verification caught a regression on **Squid ACL Policy: form (squid)** (`ED164`).

- **Host / File:** `/etc/squid/conf.d/form.conf`
- **Expected baseline:** **`allow_form`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/squid/conf.d/form.conf` without replacing the entire file with a stub.
- Restore **`allow_form`** and confirm the configuration parses cleanly.
