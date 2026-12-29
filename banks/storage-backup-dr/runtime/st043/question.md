# [Change Request] ZFS Dataset Policy: git (zfs)

Production change ticket **CR-2268** requires bringing **`ZFS Dataset Policy: git (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/git.conf`
- **Required state:** Must enforce **`tank/git`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/git.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
