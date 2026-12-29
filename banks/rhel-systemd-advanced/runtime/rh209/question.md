# [Change Request] tmpfiles.d Cleanup Spec: cms (tmpfiles)

Production change ticket **CR-4176** requires bringing **`tmpfiles.d Cleanup Spec: cms (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/cms.conf`
- **Required state:** Must enforce **`/run/cms`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/cms.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
