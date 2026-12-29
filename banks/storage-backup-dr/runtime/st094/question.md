# [Change Request] mdadm RAID Array Config: etl (mdadm)

Production change ticket **CR-1800** requires bringing **`mdadm RAID Array Config: etl (mdadm)`** back into baseline compliance.

- **Target config:** `/etc/mdadm/conf.d/etl.conf`
- **Required state:** Must enforce **`/dev/md/etl`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mdadm/conf.d/etl.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
