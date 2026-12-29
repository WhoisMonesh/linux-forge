# [Compliance Audit Finding] NFS Export Definition: gw (nfs)

Internal security & reliability review raised finding **AUD-3949** for **NFS Export Definition: gw (nfs)**.

- **Evidence path:** `/etc/exports.d/gw.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/gw`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/gw.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
