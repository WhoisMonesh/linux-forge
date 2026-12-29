# [Change Request] tmpfiles.d Cleanup Spec: adm (tmpfiles)

Production change ticket **CR-5708** requires bringing **`tmpfiles.d Cleanup Spec: adm (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/adm.conf`
- **Required state:** Must enforce **`/run/adm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/adm.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
