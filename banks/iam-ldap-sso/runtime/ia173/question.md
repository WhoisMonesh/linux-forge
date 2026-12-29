# [Change Request] SSSD Domain Profile: hr (sssd)

Production change ticket **CR-9025** requires bringing **`SSSD Domain Profile: hr (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/hr.conf`
- **Required state:** Must enforce **`[domain/hr.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/hr.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
