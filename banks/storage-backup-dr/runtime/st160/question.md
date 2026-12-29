# [Compliance Audit Finding] NFS Export Definition: file (nfs)

Internal security & reliability review raised finding **AUD-7755** for **NFS Export Definition: file (nfs)**.

- **Evidence path:** `/etc/exports.d/file.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/file`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/file.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
