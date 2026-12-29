# [Change Request] tmpfiles.d Cleanup Spec: job (tmpfiles)

Production change ticket **CR-9008** requires bringing **`tmpfiles.d Cleanup Spec: job (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/job.conf`
- **Required state:** Must enforce **`/run/job`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/job.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
