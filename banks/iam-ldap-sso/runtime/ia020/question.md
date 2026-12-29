# [Change Request] LDAP OU/User LDIF: chat (ldap)

Production change ticket **CR-5424** requires bringing **`LDAP OU/User LDIF: chat (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/chat.ldif`
- **Required state:** Must enforce **`uid=chat,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/chat.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
