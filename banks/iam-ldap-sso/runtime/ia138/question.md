# [Compliance Audit Finding] SSSD Domain Profile: bus (sssd)

Internal security & reliability review raised finding **AUD-6039** for **SSSD Domain Profile: bus (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/bus.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/bus.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/bus.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
