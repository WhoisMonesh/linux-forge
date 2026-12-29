# [Change Request] ClickHouse Table DDL: calc (ch)

Production change ticket **CR-3917** requires bringing **`ClickHouse Table DDL: calc (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/calc.sql`
- **Required state:** Must enforce **`calc_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/calc.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
