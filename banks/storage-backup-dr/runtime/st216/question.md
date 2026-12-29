# [Compliance Audit Finding] Samba Share Block: docs (smb)

Internal security & reliability review raised finding **AUD-6550** for **Samba Share Block: docs (smb)**.

- **Evidence path:** `/etc/samba/conf.d/docs.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/docs`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/docs.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
