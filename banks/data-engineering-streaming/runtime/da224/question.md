# [Compliance Audit Finding] ClickHouse Table DDL: flag (ch)

Internal security & reliability review raised finding **AUD-9766** for **ClickHouse Table DDL: flag (ch)**.

- **Evidence path:** `/opt/data/clickhouse/flag.sql`
- **Control requirement:** Configuration must explicitly enforce **`flag_logs`**.

**Acceptance Criteria:**
- Audit `/opt/data/clickhouse/flag.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
