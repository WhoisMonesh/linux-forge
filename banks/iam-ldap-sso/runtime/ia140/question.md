# [Change Request] SSSD Domain Profile: calc (sssd)

Production change ticket **CR-6707** requires bringing **`SSSD Domain Profile: calc (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/calc.conf`
- **Required state:** Must enforce **`[domain/calc.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/calc.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
