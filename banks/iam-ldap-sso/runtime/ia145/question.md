# [Change Request] SSSD Domain Profile: ci (sssd)

Production change ticket **CR-2103** requires bringing **`SSSD Domain Profile: ci (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/ci.conf`
- **Required state:** Must enforce **`[domain/ci.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/ci.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
