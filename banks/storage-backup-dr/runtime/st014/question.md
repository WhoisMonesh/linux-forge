# [Compliance Audit Finding] ZFS Dataset Policy: bus (zfs)

Internal security & reliability review raised finding **AUD-2252** for **ZFS Dataset Policy: bus (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/bus.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/bus`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/bus.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
