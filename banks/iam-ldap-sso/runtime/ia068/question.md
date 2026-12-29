# [Compliance Audit Finding] Kerberos Realm Config: arch (krb5)

Internal security & reliability review raised finding **AUD-6094** for **Kerberos Realm Config: arch (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/arch.conf`
- **Control requirement:** Configuration must explicitly enforce **`ARCH.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/arch.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
