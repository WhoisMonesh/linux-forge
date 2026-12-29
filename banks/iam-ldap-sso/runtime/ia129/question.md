# [Compliance Audit Finding] SSSD Domain Profile: app (sssd)

Internal security & reliability review raised finding **AUD-1097** for **SSSD Domain Profile: app (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/app.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/app.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/app.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
