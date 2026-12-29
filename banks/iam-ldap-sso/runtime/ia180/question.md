# [Compliance Audit Finding] SSSD Domain Profile: key (sssd)

Internal security & reliability review raised finding **AUD-6478** for **SSSD Domain Profile: key (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/key.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/key.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/key.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
