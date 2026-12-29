# [Compliance Audit Finding] mdadm RAID Array Config: cli (mdadm)

Internal security & reliability review raised finding **AUD-4112** for **mdadm RAID Array Config: cli (mdadm)**.

- **Evidence path:** `/etc/mdadm/conf.d/cli.conf`
- **Control requirement:** Configuration must explicitly enforce **`/dev/md/cli`**.

**Acceptance Criteria:**
- Audit `/etc/mdadm/conf.d/cli.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
