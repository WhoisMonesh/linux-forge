# [Staging Promotion Blocker] ClickHouse Table DDL: api (ch)

Release automation paused promotion for **ClickHouse Table DDL: api (ch)** (`DA190`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/api.sql`
- **Validation check:** Expects **`api_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/api.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
