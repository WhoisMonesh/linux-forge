# [Change Request] tmpfiles.d Cleanup Spec: db (tmpfiles)

Production change ticket **CR-9450** requires bringing **`tmpfiles.d Cleanup Spec: db (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/db.conf`
- **Required state:** Must enforce **`/run/db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/db.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
