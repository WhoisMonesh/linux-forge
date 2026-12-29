# [Compliance Audit Finding] dbt Analytics SQL Model: mesh (dbt)

Internal security & reliability review raised finding **AUD-3069** for **dbt Analytics SQL Model: mesh (dbt)**.

- **Evidence path:** `/opt/data/dbt/models/mesh.sql`
- **Control requirement:** Configuration must explicitly enforce **`raw.mesh_events`**.

**Acceptance Criteria:**
- Audit `/opt/data/dbt/models/mesh.sql`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
