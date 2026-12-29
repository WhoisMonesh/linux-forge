# [Compliance Audit Finding] LDAP OU/User LDIF: flag (ldap)

Internal security & reliability review raised finding **AUD-2232** for **LDAP OU/User LDIF: flag (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/flag.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=flag,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/flag.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
