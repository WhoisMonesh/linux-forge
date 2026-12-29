# [Compliance Audit Finding] Error Budget Policy: blob (slo)

Internal security & reliability review raised finding **AUD-6497** for **Error Budget Policy: blob (slo)**.

- **Evidence path:** `/opt/sre/budgets/blob.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: blob`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/blob.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
