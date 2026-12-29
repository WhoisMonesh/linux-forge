# [Compliance Audit Finding] Error Budget Policy: bus (slo)

Internal security & reliability review raised finding **AUD-4505** for **Error Budget Policy: bus (slo)**.

- **Evidence path:** `/opt/sre/budgets/bus.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: bus`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/bus.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
