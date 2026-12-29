# [Compliance Audit Finding] Error Budget Policy: data (slo)

Internal security & reliability review raised finding **AUD-9035** for **Error Budget Policy: data (slo)**.

- **Evidence path:** `/opt/sre/budgets/data.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: data`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/data.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
