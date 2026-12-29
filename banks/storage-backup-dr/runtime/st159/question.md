# [Change Request] NFS Export Definition: fed (nfs)

Production change ticket **CR-8776** requires bringing **`NFS Export Definition: fed (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/fed.exports`
- **Required state:** Must enforce **`/srv/nfs/fed`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/fed.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
