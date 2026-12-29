# [Compliance Audit Finding] LDAP OU/User LDIF: gql (ldap)

Internal security & reliability review raised finding **AUD-7387** for **LDAP OU/User LDIF: gql (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/gql.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=gql,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/gql.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
