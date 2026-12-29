# [Compliance Audit Finding] SSSD Domain Profile: cache (sssd)

Internal security & reliability review raised finding **AUD-9668** for **SSSD Domain Profile: cache (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/cache.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/cache.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/cache.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
