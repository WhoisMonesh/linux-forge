# [Compliance Audit Finding] Error Budget Policy: hr (slo)

Internal security & reliability review raised finding **AUD-8506** for **Error Budget Policy: hr (slo)**.

- **Evidence path:** `/opt/sre/budgets/hr.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: hr`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/hr.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
