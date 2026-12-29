# [Change Request] tmpfiles.d Cleanup Spec: ci (tmpfiles)

Production change ticket **CR-5435** requires bringing **`tmpfiles.d Cleanup Spec: ci (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/ci.conf`
- **Required state:** Must enforce **`/run/ci`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/ci.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
