# [Compliance Audit Finding] Crossplane Resource Claim: img (xplane)

Internal security & reliability review raised finding **AUD-8774** for **Crossplane Resource Claim: img (xplane)**.

- **Evidence path:** `/opt/idp/crossplane/img.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: img-db`**.

**Acceptance Criteria:**
- Audit `/opt/idp/crossplane/img.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
