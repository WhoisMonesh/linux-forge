# [Change Request] tmpfiles.d Cleanup Spec: auth (tmpfiles)

Production change ticket **CR-7731** requires bringing **`tmpfiles.d Cleanup Spec: auth (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/auth.conf`
- **Required state:** Must enforce **`/run/auth`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/auth.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
