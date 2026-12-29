# [Staging Promotion Blocker] ClickHouse Table DDL: mesh (ch)

Release automation paused promotion for **ClickHouse Table DDL: mesh (ch)** (`DA247`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/mesh.sql`
- **Validation check:** Expects **`mesh_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/mesh.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
