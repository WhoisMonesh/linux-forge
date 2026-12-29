# [Compliance Audit Finding] Samba Share Block: key (smb)

Internal security & reliability review raised finding **AUD-4945** for **Samba Share Block: key (smb)**.

- **Evidence path:** `/etc/samba/conf.d/key.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/key`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/key.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
