# [Compliance Audit Finding] dbt Analytics SQL Model: flow (dbt)

Internal security & reliability review raised finding **AUD-6750** for **dbt Analytics SQL Model: flow (dbt)**.

- **Evidence path:** `/opt/data/dbt/models/flow.sql`
- **Control requirement:** Configuration must explicitly enforce **`raw.flow_events`**.

**Acceptance Criteria:**
- Audit `/opt/data/dbt/models/flow.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
