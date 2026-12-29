# [Compliance Audit Finding] NFS Export Definition: geo (nfs)

Internal security & reliability review raised finding **AUD-7630** for **NFS Export Definition: geo (nfs)**.

- **Evidence path:** `/etc/exports.d/geo.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/geo`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/geo.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
