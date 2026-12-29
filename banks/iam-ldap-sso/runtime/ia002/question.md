# [Compliance Audit Finding] LDAP OU/User LDIF: adm (ldap)

Internal security & reliability review raised finding **AUD-2268** for **LDAP OU/User LDIF: adm (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/adm.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=adm,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/adm.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
