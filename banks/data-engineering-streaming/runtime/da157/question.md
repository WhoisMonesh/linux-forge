# [Compliance Audit Finding] dbt Analytics SQL Model: evt (dbt)

Internal security & reliability review raised finding **AUD-6490** for **dbt Analytics SQL Model: evt (dbt)**.

- **Evidence path:** `/opt/data/dbt/models/evt.sql`
- **Control requirement:** Configuration must explicitly enforce **`raw.evt_events`**.

**Acceptance Criteria:**
- Audit `/opt/data/dbt/models/evt.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
