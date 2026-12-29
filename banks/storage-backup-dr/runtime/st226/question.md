# [Compliance Audit Finding] Samba Share Block: form (smb)

Internal security & reliability review raised finding **AUD-5678** for **Samba Share Block: form (smb)**.

- **Evidence path:** `/etc/samba/conf.d/form.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/form`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/form.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
