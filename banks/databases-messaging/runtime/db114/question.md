# [Post-Deploy Regression] Redis Hardening: chat (redis)

Following the latest release window, canary verification caught a regression on **Redis Hardening: chat (redis)** (`DB114`).

- **Host / File:** `/etc/redis/conf.d/chat.conf`
- **Expected baseline:** **`bind 127.0.0.1`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/redis/conf.d/chat.conf` without replacing the entire file with a stub.
- Restore **`bind 127.0.0.1`** and confirm the configuration parses cleanly.
