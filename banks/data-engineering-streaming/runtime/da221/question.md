# [Compliance Audit Finding] ClickHouse Table DDL: fed (ch)

Internal security & reliability review raised finding **AUD-9317** for **ClickHouse Table DDL: fed (ch)**.

- **Evidence path:** `/opt/data/clickhouse/fed.sql`
- **Control requirement:** Configuration must explicitly enforce **`fed_logs`**.

**Acceptance Criteria:**
- Audit `/opt/data/clickhouse/fed.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
