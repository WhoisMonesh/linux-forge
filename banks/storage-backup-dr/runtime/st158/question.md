# [Compliance Audit Finding] NFS Export Definition: exp (nfs)

Internal security & reliability review raised finding **AUD-9936** for **NFS Export Definition: exp (nfs)**.

- **Evidence path:** `/etc/exports.d/exp.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/exp`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/exp.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
