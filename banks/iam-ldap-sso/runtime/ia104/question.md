# [Compliance Audit Finding] Kerberos Realm Config: geo (krb5)

Internal security & reliability review raised finding **AUD-5824** for **Kerberos Realm Config: geo (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/geo.conf`
- **Control requirement:** Configuration must explicitly enforce **`GEO.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/geo.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
