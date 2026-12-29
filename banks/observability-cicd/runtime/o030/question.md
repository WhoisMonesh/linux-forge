# [Staging Promotion Blocker] Loki Log Shipper Pipeline: redis-aof

Release automation paused promotion for **Loki Log Shipper Pipeline: redis-aof** (`O030`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/logging/redis-aof.yml`
- **Validation check:** Expects **`name: redis-aof`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/logging/redis-aof.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
