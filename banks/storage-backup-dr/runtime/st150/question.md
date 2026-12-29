# [Change Request] NFS Export Definition: cron (nfs)

Production change ticket **CR-5398** requires bringing **`NFS Export Definition: cron (nfs)`** back into baseline compliance.

- **Target config:** `/etc/exports.d/cron.exports`
- **Required state:** Must enforce **`/srv/nfs/cron`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/exports.d/cron.exports` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
