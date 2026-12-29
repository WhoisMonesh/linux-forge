# [Change Request] Kerberos Realm Config: core (krb5)

Production change ticket **CR-3745** requires bringing **`Kerberos Realm Config: core (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/core.conf`
- **Required state:** Must enforce **`CORE.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/core.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
