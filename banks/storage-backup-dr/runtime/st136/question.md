# [Change Request] NFS Export Definition: blob (nfs)

Production change ticket **CR-4847** requires bringing **`NFS Export Definition: blob (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/blob.exports`
- **Required state:** Must enforce **`/srv/nfs/blob`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/blob.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
