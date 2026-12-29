# [Compliance Audit Finding] LDAP OU/User LDIF: calc (ldap)

Internal security & reliability review raised finding **AUD-5170** for **LDAP OU/User LDIF: calc (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/calc.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=calc,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/calc.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
