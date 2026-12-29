# [Compliance Audit Finding] Error Budget Policy: git (slo)

Internal security & reliability review raised finding **AUD-7836** for **Error Budget Policy: git (slo)**.

- **Evidence path:** `/opt/sre/budgets/git.yaml`
- **Control requirement:** Configuration must explicitly enforce **`service: git`**.

**Acceptance Criteria:**
- Audit `/opt/sre/budgets/git.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
