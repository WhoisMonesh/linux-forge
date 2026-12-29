# [Compliance Audit Finding] NFS Export Definition: git (nfs)

Internal security & reliability review raised finding **AUD-2946** for **NFS Export Definition: git (nfs)**.

- **Evidence path:** `/etc/exports.d/git.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/git`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/git.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
