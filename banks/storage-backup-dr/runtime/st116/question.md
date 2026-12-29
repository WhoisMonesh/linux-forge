# [Compliance Audit Finding] mdadm RAID Array Config: inv (mdadm)

Internal security & reliability review raised finding **AUD-8807** for **mdadm RAID Array Config: inv (mdadm)**.

- **Evidence path:** `/etc/mdadm/conf.d/inv.conf`
- **Control requirement:** Configuration must explicitly enforce **`/dev/md/inv`**.

**Acceptance Criteria:**
- Audit `/etc/mdadm/conf.d/inv.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
