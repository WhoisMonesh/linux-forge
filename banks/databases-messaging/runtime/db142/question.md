# [Staging Promotion Blocker] Redis Hardening: ingest (redis)

Release automation paused promotion for **Redis Hardening: ingest (redis)** (`DB142`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/redis/conf.d/ingest.conf`
- **Validation check:** Expects **`bind 127.0.0.1`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/redis/conf.d/ingest.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
