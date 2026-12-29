# [Staging Promotion Blocker] Prometheus Alert Rule: RedisMemoryFull

Release automation paused promotion for **Prometheus Alert Rule: RedisMemoryFull** (`O011`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/prometheus/alerts/RedisMemoryFull.yml`
- **Validation check:** Expects **`alert: RedisMemoryFull`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/prometheus/alerts/RedisMemoryFull.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
