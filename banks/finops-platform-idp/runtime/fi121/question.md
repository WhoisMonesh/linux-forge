# [Compliance Audit Finding] Crossplane Resource Claim: mail (xplane)

Internal security & reliability review raised finding **AUD-1509** for **Crossplane Resource Claim: mail (xplane)**.

- **Evidence path:** `/opt/idp/crossplane/mail.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: mail-db`**.

**Acceptance Criteria:**
- Audit `/opt/idp/crossplane/mail.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
