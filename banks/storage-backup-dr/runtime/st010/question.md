# [Compliance Audit Finding] ZFS Dataset Policy: batch (zfs)

Internal security & reliability review raised finding **AUD-3924** for **ZFS Dataset Policy: batch (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/batch.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/batch`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/batch.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
