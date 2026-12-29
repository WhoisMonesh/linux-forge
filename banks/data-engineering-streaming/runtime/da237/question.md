# [Compliance Audit Finding] ClickHouse Table DDL: idx (ch)

Internal security & reliability review raised finding **AUD-6261** for **ClickHouse Table DDL: idx (ch)**.

- **Evidence path:** `/opt/data/clickhouse/idx.sql`
- **Control requirement:** Configuration must explicitly enforce **`idx_logs`**.

**Acceptance Criteria:**
- Audit `/opt/data/clickhouse/idx.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
