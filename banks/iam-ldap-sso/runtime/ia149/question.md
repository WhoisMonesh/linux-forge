# [Compliance Audit Finding] SSSD Domain Profile: crm (sssd)

Internal security & reliability review raised finding **AUD-9606** for **SSSD Domain Profile: crm (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/crm.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/crm.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/crm.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
