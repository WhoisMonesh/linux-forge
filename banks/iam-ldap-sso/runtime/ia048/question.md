# [Change Request] LDAP OU/User LDIF: hook (ldap)

Production change ticket **CR-7763** requires bringing **`LDAP OU/User LDIF: hook (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/hook.ldif`
- **Required state:** Must enforce **`uid=hook,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/hook.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
