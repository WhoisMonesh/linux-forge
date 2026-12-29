# [Change Request] ClickHouse Table DDL: db (ch)

Production change ticket **CR-2434** requires bringing **`ClickHouse Table DDL: db (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/db.sql`
- **Required state:** Must enforce **`db_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/db.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
