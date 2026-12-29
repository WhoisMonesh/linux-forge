# [Staging Promotion Blocker] Redis Hardening: billing (redis)

Release automation paused promotion for **Redis Hardening: billing (redis)** (`DB108`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/redis/conf.d/billing.conf`
- **Validation check:** Expects **`bind 127.0.0.1`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/redis/conf.d/billing.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
