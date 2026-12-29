# [Compliance Audit Finding] dbt Analytics SQL Model: calc (dbt)

Internal security & reliability review raised finding **AUD-3724** for **dbt Analytics SQL Model: calc (dbt)**.

- **Evidence path:** `/opt/data/dbt/models/calc.sql`
- **Control requirement:** Configuration must explicitly enforce **`raw.calc_events`**.

**Acceptance Criteria:**
- Audit `/opt/data/dbt/models/calc.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
