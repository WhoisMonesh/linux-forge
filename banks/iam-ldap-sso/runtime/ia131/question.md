# [Compliance Audit Finding] SSSD Domain Profile: auth (sssd)

Internal security & reliability review raised finding **AUD-8054** for **SSSD Domain Profile: auth (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/auth.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/auth.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/auth.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
