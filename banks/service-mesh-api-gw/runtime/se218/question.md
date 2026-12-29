# [Compliance Audit Finding] Kong Declarative Route: etl (kong)

Internal security & reliability review raised finding **AUD-7818** for **Kong Declarative Route: etl (kong)**.

- **Evidence path:** `/etc/kong/routes/etl.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: etl-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/etl.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
