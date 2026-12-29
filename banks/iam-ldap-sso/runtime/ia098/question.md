# [Compliance Audit Finding] Kerberos Realm Config: file (krb5)

Internal security & reliability review raised finding **AUD-8757** for **Kerberos Realm Config: file (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/file.conf`
- **Control requirement:** Configuration must explicitly enforce **`FILE.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/file.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
