# [Compliance Audit Finding] Kerberos Realm Config: form (krb5)

Internal security & reliability review raised finding **AUD-1868** for **Kerberos Realm Config: form (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/form.conf`
- **Control requirement:** Configuration must explicitly enforce **`FORM.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/form.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
