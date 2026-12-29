# [Change Request] ClickHouse Table DDL: git (ch)

Production change ticket **CR-6730** requires bringing **`ClickHouse Table DDL: git (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/git.sql`
- **Required state:** Must enforce **`git_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/git.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
