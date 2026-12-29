# [Compliance Audit Finding] Kong Declarative Route: mesh (kong)

Internal security & reliability review raised finding **AUD-2809** for **Kong Declarative Route: mesh (kong)**.

- **Evidence path:** `/etc/kong/routes/mesh.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: mesh-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/mesh.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
