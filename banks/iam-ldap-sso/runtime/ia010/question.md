# [Change Request] LDAP OU/User LDIF: batch (ldap)

Production change ticket **CR-4680** requires bringing **`LDAP OU/User LDIF: batch (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/batch.ldif`
- **Required state:** Must enforce **`uid=batch,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/batch.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
