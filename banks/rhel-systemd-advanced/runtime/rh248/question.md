# [Change Request] tmpfiles.d Cleanup Spec: meta (tmpfiles)

Production change ticket **CR-3756** requires bringing **`tmpfiles.d Cleanup Spec: meta (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/meta.conf`
- **Required state:** Must enforce **`/run/meta`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/meta.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
