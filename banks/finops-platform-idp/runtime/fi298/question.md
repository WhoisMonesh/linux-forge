# [Compliance Audit Finding] FinOps Budget Policy: iam (finops)

Internal security & reliability review raised finding **AUD-4955** for **FinOps Budget Policy: iam (finops)**.

- **Evidence path:** `/opt/idp/finops/iam.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: iam`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/iam.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
