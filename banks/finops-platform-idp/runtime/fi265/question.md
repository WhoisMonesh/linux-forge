# [Compliance Audit Finding] FinOps Budget Policy: cart (finops)

Internal security & reliability review raised finding **AUD-4801** for **FinOps Budget Policy: cart (finops)**.

- **Evidence path:** `/opt/idp/finops/cart.yaml`
- **Control requirement:** Configuration must explicitly enforce **`team: cart`**.

**Acceptance Criteria:**
- Audit `/opt/idp/finops/cart.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
