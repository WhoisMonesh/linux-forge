# [Change Request] mdadm RAID Array Config: hr (mdadm)

Production change ticket **CR-1590** requires bringing **`mdadm RAID Array Config: hr (mdadm)`** back into baseline compliance.

- **Target config:** `/etc/mdadm/conf.d/hr.conf`
- **Required state:** Must enforce **`/dev/md/hr`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mdadm/conf.d/hr.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
