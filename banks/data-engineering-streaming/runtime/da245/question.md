# [Staging Promotion Blocker] ClickHouse Table DDL: mail (ch)

Release automation paused promotion for **ClickHouse Table DDL: mail (ch)** (`DA245`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/clickhouse/mail.sql`
- **Validation check:** Expects **`mail_logs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/clickhouse/mail.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
