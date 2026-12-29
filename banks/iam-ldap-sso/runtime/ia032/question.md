# [Compliance Audit Finding] LDAP OU/User LDIF: etl (ldap)

Internal security & reliability review raised finding **AUD-4978** for **LDAP OU/User LDIF: etl (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/etl.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=etl,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/etl.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
