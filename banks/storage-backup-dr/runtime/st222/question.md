# [Compliance Audit Finding] Samba Share Block: file (smb)

Internal security & reliability review raised finding **AUD-7183** for **Samba Share Block: file (smb)**.

- **Evidence path:** `/etc/samba/conf.d/file.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/file`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/file.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
