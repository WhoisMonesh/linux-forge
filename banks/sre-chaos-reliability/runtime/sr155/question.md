# [Compliance Audit Finding] Error Budget Policy: edge (slo)

Internal security & reliability review raised finding **AUD-8455** for **Error Budget Policy: edge (slo)**.

- **Evidence path:** `/opt/sre/budgets/edge.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: edge`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/edge.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
