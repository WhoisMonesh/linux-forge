# [Change Request] NFS Export Definition: auto (nfs)

Production change ticket **CR-2017** requires bringing **`NFS Export Definition: auto (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/auto.exports`
- **Required state:** Must enforce **`/srv/nfs/auto`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/auto.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
