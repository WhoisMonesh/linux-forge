# [Compliance Audit Finding] LDAP OU/User LDIF: api (ldap)

Internal security & reliability review raised finding **AUD-9304** for **LDAP OU/User LDIF: api (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/api.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=api,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/api.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
