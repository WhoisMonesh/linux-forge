# [Compliance Audit Finding] NFS Export Definition: etl (nfs)

Internal security & reliability review raised finding **AUD-8851** for **NFS Export Definition: etl (nfs)**.

- **Evidence path:** `/etc/exports.d/etl.exports`
- **Control requirement:** Configuration must explicitly enforce **`/srv/nfs/etl`**.

**Acceptance Criteria:**
- Audit `/etc/exports.d/etl.exports`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
