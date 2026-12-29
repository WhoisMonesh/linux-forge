# [Compliance Audit Finding] Kerberos Realm Config: ci (krb5)

Internal security & reliability review raised finding **AUD-1221** for **Kerberos Realm Config: ci (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/ci.conf`
- **Control requirement:** Configuration must explicitly enforce **`CI.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/ci.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
