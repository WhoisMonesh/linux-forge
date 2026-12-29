# [Change Request] NFS Export Definition: alert (nfs)

Production change ticket **CR-8178** requires bringing **`NFS Export Definition: alert (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/alert.exports`
- **Required state:** Must enforce **`/srv/nfs/alert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/alert.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
