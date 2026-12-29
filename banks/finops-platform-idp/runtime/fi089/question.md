# [Compliance Audit Finding] Crossplane Resource Claim: data (xplane)

Internal security & reliability review raised finding **AUD-9712** for **Crossplane Resource Claim: data (xplane)**.

- **Evidence path:** `/opt/idp/crossplane/data.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: data-db`**.

**Acceptance Criteria:**
- Audit `/opt/idp/crossplane/data.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
