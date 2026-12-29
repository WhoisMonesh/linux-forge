# [Compliance Audit Finding] ZFS Dataset Policy: inv (zfs)

Internal security & reliability review raised finding **AUD-3405** for **ZFS Dataset Policy: inv (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/inv.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/inv`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/inv.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
