# [Change Request] mdadm RAID Array Config: ha (mdadm)

Production change ticket **CR-1798** requires bringing **`mdadm RAID Array Config: ha (mdadm)`** back into baseline compliance.

- **Target config:** `/etc/mdadm/conf.d/ha.conf`
- **Required state:** Must enforce **`/dev/md/ha`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mdadm/conf.d/ha.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
