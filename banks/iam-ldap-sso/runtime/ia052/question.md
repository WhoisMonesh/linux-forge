# [Compliance Audit Finding] LDAP OU/User LDIF: img (ldap)

Internal security & reliability review raised finding **AUD-5723** for **LDAP OU/User LDIF: img (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/img.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=img,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/img.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
