# [Compliance Audit Finding] Kerberos Realm Config: cache (krb5)

Internal security & reliability review raised finding **AUD-4089** for **Kerberos Realm Config: cache (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/cache.conf`
- **Control requirement:** Configuration must explicitly enforce **`CACHE.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/cache.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
