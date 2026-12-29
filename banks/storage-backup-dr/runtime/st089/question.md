# [Compliance Audit Finding] mdadm RAID Array Config: data (mdadm)

Internal security & reliability review raised finding **AUD-2368** for **mdadm RAID Array Config: data (mdadm)**.

- **Evidence path:** `/etc/mdadm/conf.d/data.conf`
- **Control requirement:** Configuration must explicitly enforce **`/dev/md/data`**.

**Acceptance Criteria:**
- Audit `/etc/mdadm/conf.d/data.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
