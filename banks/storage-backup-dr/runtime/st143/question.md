# [Change Request] NFS Export Definition: cert (nfs)

Production change ticket **CR-6773** requires bringing **`NFS Export Definition: cert (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/cert.exports`
- **Required state:** Must enforce **`/srv/nfs/cert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/cert.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
