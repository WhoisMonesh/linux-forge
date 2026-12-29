# [Change Request] ZFS Dataset Policy: flag (zfs)

Production change ticket **CR-9759** requires bringing **`ZFS Dataset Policy: flag (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/flag.conf`
- **Required state:** Must enforce **`tank/flag`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/flag.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
