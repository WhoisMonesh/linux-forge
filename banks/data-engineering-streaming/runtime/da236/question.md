# [Change Request] ClickHouse Table DDL: iam (ch)

Production change ticket **CR-3633** requires bringing **`ClickHouse Table DDL: iam (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/iam.sql`
- **Required state:** Must enforce **`iam_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/iam.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
