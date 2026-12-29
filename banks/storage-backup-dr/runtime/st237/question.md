# [Compliance Audit Finding] Samba Share Block: idx (smb)

Internal security & reliability review raised finding **AUD-2152** for **Samba Share Block: idx (smb)**.

- **Evidence path:** `/etc/samba/conf.d/idx.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/idx`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/idx.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
