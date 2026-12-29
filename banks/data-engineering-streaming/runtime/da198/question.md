# [Change Request] ClickHouse Table DDL: blob (ch)

Production change ticket **CR-6948** requires bringing **`ClickHouse Table DDL: blob (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/blob.sql`
- **Required state:** Must enforce **`blob_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/blob.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
