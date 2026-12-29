# [Compliance Audit Finding] LDAP OU/User LDIF: job (ldap)

Internal security & reliability review raised finding **AUD-8867** for **LDAP OU/User LDIF: job (ldap)**.

- **Evidence path:** `/etc/ldap/ldif/job.ldif`
- **Control requirement:** Configuration must explicitly enforce **`uid=job,ou=users`**.

**Acceptance Criteria:**
- Audit `/etc/ldap/ldif/job.ldif`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
