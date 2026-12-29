# [Change Request] tmpfiles.d Cleanup Spec: batch (tmpfiles)

Production change ticket **CR-4676** requires bringing **`tmpfiles.d Cleanup Spec: batch (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/batch.conf`
- **Required state:** Must enforce **`/run/batch`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/batch.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
