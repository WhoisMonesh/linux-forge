# [Compliance Audit Finding] Samba Share Block: cms (smb)

Internal security & reliability review raised finding **AUD-4239** for **Samba Share Block: cms (smb)**.

- **Evidence path:** `/etc/samba/conf.d/cms.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/cms`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/cms.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
