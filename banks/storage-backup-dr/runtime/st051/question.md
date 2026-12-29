# [Compliance Audit Finding] ZFS Dataset Policy: idx (zfs)

Internal security & reliability review raised finding **AUD-6553** for **ZFS Dataset Policy: idx (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/idx.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/idx`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/idx.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
