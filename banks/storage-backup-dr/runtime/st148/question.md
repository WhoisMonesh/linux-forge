# [Change Request] NFS Export Definition: core (nfs)

Production change ticket **CR-3142** requires bringing **`NFS Export Definition: core (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/core.exports`
- **Required state:** Must enforce **`/srv/nfs/core`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/core.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
