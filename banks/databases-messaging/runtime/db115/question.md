# [Staging Promotion Blocker] Redis Hardening: checkout (redis)

Release automation paused promotion for **Redis Hardening: checkout (redis)** (`DB115`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/redis/conf.d/checkout.conf`
- **Validation check:** Expects **`bind 127.0.0.1`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/redis/conf.d/checkout.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
