# [Change Request] LDAP OU/User LDIF: geo (ldap)

Production change ticket **CR-9477** requires bringing **`LDAP OU/User LDIF: geo (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/geo.ldif`
- **Required state:** Must enforce **`uid=geo,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/geo.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
