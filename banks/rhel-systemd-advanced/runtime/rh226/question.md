# [Change Request] tmpfiles.d Cleanup Spec: form (tmpfiles)

Production change ticket **CR-2488** requires bringing **`tmpfiles.d Cleanup Spec: form (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/form.conf`
- **Required state:** Must enforce **`/run/form`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/form.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
