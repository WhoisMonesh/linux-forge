# [Change Request] ClickHouse Table DDL: job (ch)

Production change ticket **CR-7378** requires bringing **`ClickHouse Table DDL: job (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/job.sql`
- **Required state:** Must enforce **`job_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/job.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
