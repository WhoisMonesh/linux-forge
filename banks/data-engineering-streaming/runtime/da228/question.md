# [Compliance Audit Finding] ClickHouse Table DDL: geo (ch)

Internal security & reliability review raised finding **AUD-2417** for **ClickHouse Table DDL: geo (ch)**.

- **Evidence path:** `/opt/data/clickhouse/geo.sql`
- **Control requirement:** Configuration must explicitly enforce **`geo_logs`**.

**Acceptance Criteria:**
- Audit `/opt/data/clickhouse/geo.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
