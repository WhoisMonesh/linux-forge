# [Change Request] SSSD Domain Profile: fw (sssd)

Production change ticket **CR-2737** requires bringing **`SSSD Domain Profile: fw (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/fw.conf`
- **Required state:** Must enforce **`[domain/fw.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/fw.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
