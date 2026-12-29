# [Compliance Audit Finding] mdadm RAID Array Config: db (mdadm)

Internal security & reliability review raised finding **AUD-3484** for **mdadm RAID Array Config: db (mdadm)**.

- **Evidence path:** `/etc/mdadm/conf.d/db.conf`
- **Control requirement:** Configuration must explicitly enforce **`/dev/md/db`**.

**Acceptance Criteria:**
- Audit `/etc/mdadm/conf.d/db.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
