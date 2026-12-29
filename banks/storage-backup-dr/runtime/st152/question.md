# [Compliance Audit Finding] NFS Export Definition: db (nfs)

Internal security & reliability review raised finding **AUD-2587** for **NFS Export Definition: db (nfs)**.

- **Evidence path:** `/etc/exports.d/db.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/db`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/db.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
