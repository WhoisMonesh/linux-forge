# [Staging Promotion Blocker] ClickHouse Table DDL: cache (ch)

Release automation paused promotion for **ClickHouse Table DDL: cache (ch)** (`DA201`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/cache.sql`
- **Validation check:** Expects **`cache_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/cache.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
