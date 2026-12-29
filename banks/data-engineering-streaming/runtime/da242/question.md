# [Staging Promotion Blocker] ClickHouse Table DDL: key (ch)

Release automation paused promotion for **ClickHouse Table DDL: key (ch)** (`DA242`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/key.sql`
- **Validation check:** Expects **`key_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/key.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
