# [Compliance Audit Finding] Samba Share Block: iam (smb)

Internal security & reliability review raised finding **AUD-6433** for **Samba Share Block: iam (smb)**.

- **Evidence path:** `/etc/samba/conf.d/iam.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/iam`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/iam.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
