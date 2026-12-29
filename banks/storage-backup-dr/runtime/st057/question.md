# [Change Request] ZFS Dataset Policy: kiosk (zfs)

Production change ticket **CR-2508** requires bringing **`ZFS Dataset Policy: kiosk (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/kiosk.conf`
- **Required state:** Must enforce **`tank/kiosk`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/kiosk.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
