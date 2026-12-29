# [Compliance Audit Finding] Kong Declarative Route: ing (kong)

Internal security & reliability review raised finding **AUD-6418** for **Kong Declarative Route: ing (kong)**.

- **Evidence path:** `/etc/kong/routes/ing.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: ing-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/ing.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
