# [Compliance Audit Finding] dbt Analytics SQL Model: data (dbt)

Internal security & reliability review raised finding **AUD-7767** for **dbt Analytics SQL Model: data (dbt)**.

- **Evidence path:** `/opt/data/dbt/models/data.sql`
- **Control requirement:** Configuration must explicitly enforce **`raw.data_events`**.

**Acceptance Criteria:**
- Audit `/opt/data/dbt/models/data.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
