# [Change Request] ClickHouse Table DDL: cli (ch)

Production change ticket **CR-8741** requires bringing **`ClickHouse Table DDL: cli (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/cli.sql`
- **Required state:** Must enforce **`cli_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/cli.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
