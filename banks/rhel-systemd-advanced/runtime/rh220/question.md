# [Change Request] tmpfiles.d Cleanup Spec: exp (tmpfiles)

Production change ticket **CR-9225** requires bringing **`tmpfiles.d Cleanup Spec: exp (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/exp.conf`
- **Required state:** Must enforce **`/run/exp`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/exp.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
