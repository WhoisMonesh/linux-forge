# [Change Request] ZFS Dataset Policy: cart (zfs)

Production change ticket **CR-1856** requires bringing **`ZFS Dataset Policy: cart (zfs)`** back into baseline compliance.

- **Target config:** `/etc/zfs/conf.d/cart.conf`
- **Required state:** Must enforce **`tank/cart`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/zfs/conf.d/cart.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
