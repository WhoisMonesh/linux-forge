# [Compliance Audit Finding] FinOps Budget Policy: job (finops)

Internal security & reliability review raised finding **AUD-3936** for **FinOps Budget Policy: job (finops)**.

- **Evidence path:** `/opt/idp/finops/job.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: job`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/job.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
