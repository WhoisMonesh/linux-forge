# [Compliance Audit Finding] Kerberos Realm Config: fw (krb5)

Internal security & reliability review raised finding **AUD-2993** for **Kerberos Realm Config: fw (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/fw.conf`
- **Control requirement:** Configuration must explicitly enforce **`FW.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/fw.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
