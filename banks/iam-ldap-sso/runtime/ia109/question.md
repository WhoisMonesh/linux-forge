# [Compliance Audit Finding] Kerberos Realm Config: ha (krb5)

Internal security & reliability review raised finding **AUD-7869** for **Kerberos Realm Config: ha (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/ha.conf`
- **Control requirement:** Configuration must explicitly enforce **`HA.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/ha.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
