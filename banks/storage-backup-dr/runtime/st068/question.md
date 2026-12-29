# [Compliance Audit Finding] mdadm RAID Array Config: arch (mdadm)

Internal security & reliability review raised finding **AUD-9514** for **mdadm RAID Array Config: arch (mdadm)**.

- **Evidence path:** `/etc/mdadm/conf.d/arch.conf`
- **Control requirement:** Configuration must explicitly enforce **`/dev/md/arch`**.

**Acceptance Criteria:**
- Audit `/etc/mdadm/conf.d/arch.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
