# [Change Request] SSSD Domain Profile: map (sssd)

Production change ticket **CR-7233** requires bringing **`SSSD Domain Profile: map (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/map.conf`
- **Required state:** Must enforce **`[domain/map.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/map.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
