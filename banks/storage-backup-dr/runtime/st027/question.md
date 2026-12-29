# [Change Request] ZFS Dataset Policy: data (zfs)

Production change ticket **CR-9001** requires bringing **`ZFS Dataset Policy: data (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/data.conf`
- **Required state:** Must enforce **`tank/data`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/data.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
