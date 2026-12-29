# [Compliance Audit Finding] NFS Export Definition: edge (nfs)

Internal security & reliability review raised finding **AUD-7576** for **NFS Export Definition: edge (nfs)**.

- **Evidence path:** `/etc/exports.d/edge.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/edge`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/edge.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
