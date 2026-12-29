# [Change Request] SSSD Domain Profile: auto (sssd)

Production change ticket **CR-5880** requires bringing **`SSSD Domain Profile: auto (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/auto.conf`
- **Required state:** Must enforce **`[domain/auto.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/auto.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
