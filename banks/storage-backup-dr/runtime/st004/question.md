# [Compliance Audit Finding] ZFS Dataset Policy: api (zfs)

Internal security & reliability review raised finding **AUD-5245** for **ZFS Dataset Policy: api (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/api.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/api`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/api.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
