# [Compliance Audit Finding] Kong Declarative Route: map (kong)

Internal security & reliability review raised finding **AUD-7224** for **Kong Declarative Route: map (kong)**.

- **Evidence path:** `/etc/kong/routes/map.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: map-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/map.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
