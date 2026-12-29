# [Compliance Audit Finding] mdadm RAID Array Config: bill (mdadm)

Internal security & reliability review raised finding **AUD-5857** for **mdadm RAID Array Config: bill (mdadm)**.

- **Evidence path:** `/etc/mdadm/conf.d/bill.conf`
- **Control requirement:** Configuration must explicitly enforce **`/dev/md/bill`**.

**Acceptance Criteria:**
- Audit `/etc/mdadm/conf.d/bill.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
