# [Compliance Audit Finding] ZFS Dataset Policy: key (zfs)

Internal security & reliability review raised finding **AUD-2183** for **ZFS Dataset Policy: key (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/key.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/key`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/key.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
