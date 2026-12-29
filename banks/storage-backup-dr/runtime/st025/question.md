# [Compliance Audit Finding] ZFS Dataset Policy: crm (zfs)

Internal security & reliability review raised finding **AUD-3799** for **ZFS Dataset Policy: crm (zfs)**.

- **Evidence path:** `/etc/zfs/conf.d/crm.conf`
- **Control requirement:** Configuration must explicitly enforce **`tank/crm`**.

**Acceptance Criteria:**
- Audit `/etc/zfs/conf.d/crm.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
