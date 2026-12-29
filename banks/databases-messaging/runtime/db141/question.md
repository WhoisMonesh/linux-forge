# [Staging Promotion Blocker] Redis Hardening: images (redis)

Release automation paused promotion for **Redis Hardening: images (redis)** (`DB141`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/redis/conf.d/images.conf`
- **Validation check:** Expects **`bind 127.0.0.1`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/redis/conf.d/images.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
