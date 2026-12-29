# [Change Request] ZFS Dataset Policy: edge (zfs)

Production change ticket **CR-3971** requires bringing **`ZFS Dataset Policy: edge (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/edge.conf`
- **Required state:** Must enforce **`tank/edge`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/edge.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
