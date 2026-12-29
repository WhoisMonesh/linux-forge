# [Change Request] ZFS Dataset Policy: auth (zfs)

Production change ticket **CR-7894** requires bringing **`ZFS Dataset Policy: auth (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/auth.conf`
- **Required state:** Must enforce **`tank/auth`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/auth.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
