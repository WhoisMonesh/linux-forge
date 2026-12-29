# [Compliance Audit Finding] Samba Share Block: git (smb)

Internal security & reliability review raised finding **AUD-9688** for **Samba Share Block: git (smb)**.

- **Evidence path:** `/etc/samba/conf.d/git.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/git`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/git.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
