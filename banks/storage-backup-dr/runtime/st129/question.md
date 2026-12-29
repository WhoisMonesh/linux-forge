# [Compliance Audit Finding] NFS Export Definition: app (nfs)

Internal security & reliability review raised finding **AUD-1577** for **NFS Export Definition: app (nfs)**.

- **Evidence path:** `/etc/exports.d/app.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/app`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/app.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
