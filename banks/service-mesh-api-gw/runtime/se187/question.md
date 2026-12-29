# [Compliance Audit Finding] Kong Declarative Route: acct (kong)

Internal security & reliability review raised finding **AUD-6258** for **Kong Declarative Route: acct (kong)**.

- **Evidence path:** `/etc/kong/routes/acct.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: acct-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/acct.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
