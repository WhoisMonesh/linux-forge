# [Compliance Audit Finding] FinOps Budget Policy: core (finops)

Internal security & reliability review raised finding **AUD-1724** for **FinOps Budget Policy: core (finops)**.

- **Evidence path:** `/opt/idp/finops/core.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: core`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/core.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
