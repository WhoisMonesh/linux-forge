# [Change Request] ClickHouse Table DDL: auto (ch)

Production change ticket **CR-4141** requires bringing **`ClickHouse Table DDL: auto (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/auto.sql`
- **Required state:** Must enforce **`auto_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/auto.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
