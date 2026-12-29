# [Change Request] NFS Export Definition: kiosk (nfs)

Production change ticket **CR-1839** requires bringing **`NFS Export Definition: kiosk (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/kiosk.exports`
- **Required state:** Must enforce **`/srv/nfs/kiosk`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/kiosk.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
