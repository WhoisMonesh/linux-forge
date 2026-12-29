# [Change Request] mdadm RAID Array Config: map (mdadm)

Production change ticket **CR-8802** requires bringing **`mdadm RAID Array Config: map (mdadm)`** back into baseline compliance.

- **Target config:** `/etc/mdadm/conf.d/map.conf`
- **Required state:** Must enforce **`/dev/md/map`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mdadm/conf.d/map.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
