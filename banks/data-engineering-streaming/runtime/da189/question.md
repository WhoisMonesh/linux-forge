# [Change Request] ClickHouse Table DDL: alert (ch)

Production change ticket **CR-8154** requires bringing **`ClickHouse Table DDL: alert (ch)`** back into baseline compliance.

- **Target config:** `/opt/data/clickhouse/alert.sql`
- **Required state:** Must enforce **`alert_logs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/clickhouse/alert.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
