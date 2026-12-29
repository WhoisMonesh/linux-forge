# [Compliance Audit Finding] dbt Analytics SQL Model: idx (dbt)

Internal security & reliability review raised finding **AUD-8412** for **dbt Analytics SQL Model: idx (dbt)**.

- **Evidence path:** `/opt/data/dbt/models/idx.sql`
- **Control requirement:** Configuration must explicitly enforce **`raw.idx_events`**.

**Acceptance Criteria:**
- Audit `/opt/data/dbt/models/idx.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
