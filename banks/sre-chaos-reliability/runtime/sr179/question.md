# [Compliance Audit Finding] Error Budget Policy: job (slo)

Internal security & reliability review raised finding **AUD-7537** for **Error Budget Policy: job (slo)**.

- **Evidence path:** `/opt/sre/budgets/job.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: job`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/job.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
