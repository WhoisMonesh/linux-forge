# [Change Request] mdadm RAID Array Config: fw (mdadm)

Production change ticket **CR-3600** requires bringing **`mdadm RAID Array Config: fw (mdadm)`** back into baseline compliance.

- **Target config:** `/etc/mdadm/conf.d/fw.conf`
- **Required state:** Must enforce **`/dev/md/fw`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mdadm/conf.d/fw.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
