# [Change Request] LDAP OU/User LDIF: arch (ldap)

Production change ticket **CR-4075** requires bringing **`LDAP OU/User LDIF: arch (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/arch.ldif`
- **Required state:** Must enforce **`uid=arch,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/arch.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
