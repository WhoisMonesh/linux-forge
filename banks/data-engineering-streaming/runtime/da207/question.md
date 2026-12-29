# [Compliance Audit Finding] ClickHouse Table DDL: ci (ch)

Internal security & reliability review raised finding **AUD-4194** for **ClickHouse Table DDL: ci (ch)**.

- **Evidence path:** `/opt/data/clickhouse/ci.sql`
- **Control requirement:** Configuration must explicitly enforce **`ci_logs`**.

**Acceptance Criteria:**
- Audit `/opt/data/clickhouse/ci.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
