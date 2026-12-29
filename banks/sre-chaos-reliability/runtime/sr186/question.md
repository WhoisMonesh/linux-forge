# [Compliance Audit Finding] Error Budget Policy: meta (slo)

Internal security & reliability review raised finding **AUD-1798** for **Error Budget Policy: meta (slo)**.

- **Evidence path:** `/opt/sre/budgets/meta.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: meta`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/meta.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
