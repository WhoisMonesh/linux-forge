# [Post-Deploy Regression] Redis Hardening: cms (redis)

Following the latest release window, canary verification caught a regression on **Redis Hardening: cms (redis)** (`DB116`).

- **Host / File:** `/etc/redis/conf.d/cms.conf`
- **Expected baseline:** **`bind 127.0.0.1`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/redis/conf.d/cms.conf` without replacing the entire file with a stub.
- Restore **`bind 127.0.0.1`** and confirm the configuration parses cleanly.
