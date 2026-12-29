# [Compliance Audit Finding] Crossplane Resource Claim: app (xplane)

Internal security & reliability review raised finding **AUD-7256** for **Crossplane Resource Claim: app (xplane)**.

- **Evidence path:** `/opt/idp/crossplane/app.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: app-db`**.

**Acceptance Criteria:**
- Audit `/opt/idp/crossplane/app.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
