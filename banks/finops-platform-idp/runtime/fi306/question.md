# [Compliance Audit Finding] FinOps Budget Policy: log (finops)

Internal security & reliability review raised finding **AUD-4593** for **FinOps Budget Policy: log (finops)**.

- **Evidence path:** `/opt/idp/finops/log.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: log`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/log.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
