# [Change Request] LDAP OU/User LDIF: flow (ldap)

Production change ticket **CR-6192** requires bringing **`LDAP OU/User LDIF: flow (ldap)`** back into baseline compliance.

- **Target config:** `/etc/ldap/ldif/flow.ldif`
- **Required state:** Must enforce **`uid=flow,ou=users`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/ldap/ldif/flow.ldif` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
