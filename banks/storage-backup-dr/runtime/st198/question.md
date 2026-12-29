# [Compliance Audit Finding] Samba Share Block: blob (smb)

Internal security & reliability review raised finding **AUD-1029** for **Samba Share Block: blob (smb)**.

- **Evidence path:** `/etc/samba/conf.d/blob.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/blob`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/blob.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
