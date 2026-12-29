# [Compliance Audit Finding] Error Budget Policy: auto (slo)

Internal security & reliability review raised finding **AUD-4863** for **Error Budget Policy: auto (slo)**.

- **Evidence path:** `/opt/sre/budgets/auto.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: auto`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/auto.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
