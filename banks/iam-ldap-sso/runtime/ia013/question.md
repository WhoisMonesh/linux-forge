# [Change Request] LDAP OU/User LDIF: boot (ldap)

Production change ticket **CR-6698** requires bringing **`LDAP OU/User LDIF: boot (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/boot.ldif`
- **Required state:** Must enforce **`uid=boot,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/boot.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
