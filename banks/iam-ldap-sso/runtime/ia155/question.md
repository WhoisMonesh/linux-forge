# [Compliance Audit Finding] SSSD Domain Profile: edge (sssd)

Internal security & reliability review raised finding **AUD-9906** for **SSSD Domain Profile: edge (sssd)**.

- **Evidence path:** `/etc/sssd/conf.d/edge.conf`
- **Control requirement:** Configuration must explicitly enforce **`[domain/edge.internal]`**.

**Acceptance Criteria:**
- Audit `/etc/sssd/conf.d/edge.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
