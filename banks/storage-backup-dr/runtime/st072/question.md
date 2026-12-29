# [Compliance Audit Finding] mdadm RAID Array Config: batch (mdadm)

Internal security & reliability review raised finding **AUD-5497** for **mdadm RAID Array Config: batch (mdadm)**.

- **Evidence path:** `/etc/mdadm/conf.d/batch.conf`
- **Control requirement:** Configuration must explicitly enforce **`/dev/md/batch`**.

**Acceptance Criteria:**
- Audit `/etc/mdadm/conf.d/batch.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
