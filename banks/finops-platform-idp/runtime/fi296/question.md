# [Compliance Audit Finding] FinOps Budget Policy: hook (finops)

Internal security & reliability review raised finding **AUD-3466** for **FinOps Budget Policy: hook (finops)**.

- **Evidence path:** `/opt/idp/finops/hook.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: hook`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/hook.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
