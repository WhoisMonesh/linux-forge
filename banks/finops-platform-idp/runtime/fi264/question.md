# [Compliance Audit Finding] FinOps Budget Policy: calc (finops)

Internal security & reliability review raised finding **AUD-7940** for **FinOps Budget Policy: calc (finops)**.

- **Evidence path:** `/opt/idp/finops/calc.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: calc`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/calc.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
