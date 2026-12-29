# [Compliance Audit Finding] dbt Analytics SQL Model: arch (dbt)

Internal security & reliability review raised finding **AUD-7126** for **dbt Analytics SQL Model: arch (dbt)**.

- **Evidence path:** `/opt/data/dbt/models/arch.sql`
- **Control requirement:** Configuration must explicitly enforce **`raw.arch_events`**.

**Acceptance Criteria:**
- Audit `/opt/data/dbt/models/arch.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
