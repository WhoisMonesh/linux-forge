# [Compliance Audit Finding] SSSD Domain Profile: img (sssd)

Internal security & reliability review raised finding **AUD-8283** for **SSSD Domain Profile: img (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/img.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/img.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/img.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
