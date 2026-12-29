# [Compliance Audit Finding] ZFS Dataset Policy: db (zfs)

Internal security & reliability review raised finding **AUD-3730** for **ZFS Dataset Policy: db (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/db.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/db`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/db.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
