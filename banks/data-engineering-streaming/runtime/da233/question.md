# [Change Request] ClickHouse Table DDL: ha (ch)

Production change ticket **CR-1022** requires bringing **`ClickHouse Table DDL: ha (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/ha.sql`
- **Required state:** Must enforce **`ha_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/ha.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
