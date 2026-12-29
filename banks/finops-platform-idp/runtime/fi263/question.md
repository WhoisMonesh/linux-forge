# [Compliance Audit Finding] FinOps Budget Policy: cache (finops)

Internal security & reliability review raised finding **AUD-1111** for **FinOps Budget Policy: cache (finops)**.

- **Evidence path:** `/opt/idp/finops/cache.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: cache`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/cache.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
