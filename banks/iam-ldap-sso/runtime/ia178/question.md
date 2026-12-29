# [Change Request] SSSD Domain Profile: inv (sssd)

Production change ticket **CR-6866** requires bringing **`SSSD Domain Profile: inv (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/inv.conf`
- **Required state:** Must enforce **`[domain/inv.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/inv.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
