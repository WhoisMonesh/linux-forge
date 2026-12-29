# [Change Request] SSSD Domain Profile: ha (sssd)

Production change ticket **CR-2511** requires bringing **`SSSD Domain Profile: ha (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/ha.conf`
- **Required state:** Must enforce **`[domain/ha.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/ha.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
