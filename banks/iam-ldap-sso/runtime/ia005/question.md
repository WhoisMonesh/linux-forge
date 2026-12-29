# [Compliance Audit Finding] LDAP OU/User LDIF: app (ldap)

Internal security & reliability review raised finding **AUD-9479** for **LDAP OU/User LDIF: app (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/app.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=app,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/app.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
