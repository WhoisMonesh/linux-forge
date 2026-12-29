# [Change Request] LDAP OU/User LDIF: fin (ldap)

Production change ticket **CR-6381** requires bringing **`LDAP OU/User LDIF: fin (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/fin.ldif`
- **Required state:** Must enforce **`uid=fin,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/fin.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
