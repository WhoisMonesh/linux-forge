# [Change Request] ZFS Dataset Policy: boot (zfs)

Production change ticket **CR-9027** requires bringing **`ZFS Dataset Policy: boot (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/boot.conf`
- **Required state:** Must enforce **`tank/boot`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/boot.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
