# [Staging Promotion Blocker] ClickHouse Table DDL: gql (ch)

Release automation paused promotion for **ClickHouse Table DDL: gql (ch)** (`DA230`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/gql.sql`
- **Validation check:** Expects **`gql_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/gql.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
