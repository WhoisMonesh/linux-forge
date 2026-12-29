# [Compliance Audit Finding] ClickHouse Table DDL: meta (ch)

Internal security & reliability review raised finding **AUD-5403** for **ClickHouse Table DDL: meta (ch)**.

- **Evidence path:** `/opt/data/clickhouse/meta.sql`
- **Control requirement:** Configuration must explicitly enforce **`meta_logs`**.

**Acceptance Criteria:**
- Audit `/opt/data/clickhouse/meta.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
