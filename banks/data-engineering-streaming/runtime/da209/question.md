# [Staging Promotion Blocker] ClickHouse Table DDL: cms (ch)

Release automation paused promotion for **ClickHouse Table DDL: cms (ch)** (`DA209`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/cms.sql`
- **Validation check:** Expects **`cms_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/cms.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
