# [Compliance Audit Finding] Kong Declarative Route: iam (kong)

Internal security & reliability review raised finding **AUD-6833** for **Kong Declarative Route: iam (kong)**.

- **Evidence path:** `/etc/kong/routes/iam.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: iam-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/iam.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
