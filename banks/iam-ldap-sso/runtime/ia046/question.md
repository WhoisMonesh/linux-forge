# [Change Request] LDAP OU/User LDIF: gw (ldap)

Production change ticket **CR-9136** requires bringing **`LDAP OU/User LDIF: gw (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/gw.ldif`
- **Required state:** Must enforce **`uid=gw,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/gw.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
