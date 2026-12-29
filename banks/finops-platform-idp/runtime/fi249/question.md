# [Compliance Audit Finding] FinOps Budget Policy: acct (finops)

Internal security & reliability review raised finding **AUD-1298** for **FinOps Budget Policy: acct (finops)**.

- **Evidence path:** `/opt/idp/finops/acct.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: acct`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/acct.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
