# [Change Request] tmpfiles.d Cleanup Spec: cert (tmpfiles)

Production change ticket **CR-5299** requires bringing **`tmpfiles.d Cleanup Spec: cert (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/cert.conf`
- **Required state:** Must enforce **`/run/cert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/cert.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
