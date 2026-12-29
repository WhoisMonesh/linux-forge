# [Compliance Audit Finding] Kerberos Realm Config: alert (krb5)

Internal security & reliability review raised finding **AUD-5155** for **Kerberos Realm Config: alert (krb5)**.

- **Evidence path:** `/etc/krb5.conf.d/alert.conf`
- **Control requirement:** Configuration must explicitly enforce **`ALERT.INTERNAL`**.

**Acceptance Criteria:**
- Audit `/etc/krb5.conf.d/alert.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
