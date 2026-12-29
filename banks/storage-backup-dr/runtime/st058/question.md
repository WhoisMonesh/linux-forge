# [Change Request] ZFS Dataset Policy: log (zfs)

Production change ticket **CR-7834** requires bringing **`ZFS Dataset Policy: log (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/log.conf`
- **Required state:** Must enforce **`tank/log`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/log.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
