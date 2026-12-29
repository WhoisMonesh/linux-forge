# [Compliance Audit Finding] SSSD Domain Profile: api (sssd)

Internal security & reliability review raised finding **AUD-7983** for **SSSD Domain Profile: api (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/api.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/api.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/api.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
