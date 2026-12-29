# [Change Request] SSSD Domain Profile: mesh (sssd)

Production change ticket **CR-2142** requires bringing **`SSSD Domain Profile: mesh (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/mesh.conf`
- **Required state:** Must enforce **`[domain/mesh.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/mesh.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
