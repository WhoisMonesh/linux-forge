# [Compliance Audit Finding] Samba Share Block: etl (smb)

Internal security & reliability review raised finding **AUD-2848** for **Samba Share Block: etl (smb)**.

- **Evidence path:** `/etc/samba/conf.d/etl.conf`
- **Control requirement:** Configuration must explicitly enforce **`path = /srv/smb/etl`**.

**Acceptance Criteria:**
- Audit `/etc/samba/conf.d/etl.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
