# [Compliance Audit Finding] ZFS Dataset Policy: bak (zfs)

Internal security & reliability review raised finding **AUD-8423** for **ZFS Dataset Policy: bak (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/bak.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/bak`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/bak.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
