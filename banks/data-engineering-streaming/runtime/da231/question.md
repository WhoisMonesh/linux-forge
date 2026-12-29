# [Staging Promotion Blocker] ClickHouse Table DDL: grpc (ch)

Release automation paused promotion for **ClickHouse Table DDL: grpc (ch)** (`DA231`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/grpc.sql`
- **Validation check:** Expects **`grpc_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/grpc.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
