# [Compliance Audit Finding] FinOps Budget Policy: boot (finops)

Internal security & reliability review raised finding **AUD-8059** for **FinOps Budget Policy: boot (finops)**.

- **Evidence path:** `/opt/idp/finops/boot.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: boot`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/boot.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
