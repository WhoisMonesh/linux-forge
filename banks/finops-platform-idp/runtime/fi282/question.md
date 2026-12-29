# [Compliance Audit Finding] FinOps Budget Policy: exp (finops)

Internal security & reliability review raised finding **AUD-6385** for **FinOps Budget Policy: exp (finops)**.

- **Evidence path:** `/opt/idp/finops/exp.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: exp`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/exp.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
