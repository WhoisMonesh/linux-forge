# [Compliance Audit Finding] Kong Declarative Route: ci (kong)

Internal security & reliability review raised finding **AUD-1784** for **Kong Declarative Route: ci (kong)**.

- **Evidence path:** `/etc/kong/routes/ci.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: ci-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/ci.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
