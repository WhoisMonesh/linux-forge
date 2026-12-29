# [Compliance Audit Finding] Error Budget Policy: ing (slo)

Internal security & reliability review raised finding **AUD-4568** for **Error Budget Policy: ing (slo)**.

- **Evidence path:** `/opt/sre/budgets/ing.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: ing`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/ing.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
