# [Change Request] tmpfiles.d Cleanup Spec: mail (tmpfiles)

Production change ticket **CR-7525** requires bringing **`tmpfiles.d Cleanup Spec: mail (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/mail.conf`
- **Required state:** Must enforce **`/run/mail`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/mail.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
