# [Compliance Audit Finding] LDAP OU/User LDIF: hr (ldap)

Internal security & reliability review raised finding **AUD-4201** for **LDAP OU/User LDIF: hr (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/hr.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=hr,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/hr.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
