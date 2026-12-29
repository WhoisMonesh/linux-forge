# [Change Request] NFS Export Definition: cache (nfs)

Production change ticket **CR-3097** requires bringing **`NFS Export Definition: cache (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/cache.exports`
- **Required state:** Must enforce **`/srv/nfs/cache`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/cache.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
