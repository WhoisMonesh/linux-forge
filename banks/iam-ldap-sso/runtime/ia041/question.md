# [Compliance Audit Finding] LDAP OU/User LDIF: fw (ldap)

Internal security & reliability review raised finding **AUD-4960** for **LDAP OU/User LDIF: fw (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/fw.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=fw,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/fw.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
