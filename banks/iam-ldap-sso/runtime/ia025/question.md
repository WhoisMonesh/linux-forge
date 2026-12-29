# [Change Request] LDAP OU/User LDIF: crm (ldap)

Production change ticket **CR-8906** requires bringing **`LDAP OU/User LDIF: crm (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/crm.ldif`
- **Required state:** Must enforce **`uid=crm,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/crm.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
