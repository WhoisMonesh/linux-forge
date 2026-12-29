# [Compliance Audit Finding] Error Budget Policy: batch (slo)

Internal security & reliability review raised finding **AUD-2910** for **Error Budget Policy: batch (slo)**.

- **Evidence path:** `/opt/sre/budgets/batch.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: batch`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/batch.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
