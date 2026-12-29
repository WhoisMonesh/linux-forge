# [Compliance Audit Finding] Kerberos Realm Config: inv (krb5)

Internal security & reliability review raised finding **AUD-4644** for **Kerberos Realm Config: inv (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/inv.conf`
- **Control requirement:** Configuration must explicitly enforce **`INV.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/inv.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
