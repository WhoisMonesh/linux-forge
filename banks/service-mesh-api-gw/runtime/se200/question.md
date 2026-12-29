# [Compliance Audit Finding] Kong Declarative Route: bus (kong)

Internal security & reliability review raised finding **AUD-5354** for **Kong Declarative Route: bus (kong)**.

- **Evidence path:** `/etc/kong/routes/bus.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: bus-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/bus.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
