# [Post-Deploy Regression] Redis Hardening: downloads (redis)

Following the latest release window, canary verification caught a regression on **Redis Hardening: downloads (redis)** (`DB122`).

- **Host / File:** `/etc/redis/conf.d/downloads.conf`
- **Expected baseline:** **`bind 127.0.0.1`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/redis/conf.d/downloads.conf` without replacing the entire file with a stub.
- Restore **`bind 127.0.0.1`** and confirm the configuration parses cleanly.
