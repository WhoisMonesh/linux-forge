# [Staging Promotion Blocker] ClickHouse Table DDL: fin (ch)

Release automation paused promotion for **ClickHouse Table DDL: fin (ch)** (`DA223`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/fin.sql`
- **Validation check:** Expects **`fin_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/fin.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
