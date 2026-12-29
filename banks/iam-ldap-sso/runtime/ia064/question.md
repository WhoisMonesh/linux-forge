# [Change Request] Kerberos Realm Config: adm (krb5)

Production change ticket **CR-6014** requires bringing **`Kerberos Realm Config: adm (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/adm.conf`
- **Required state:** Must enforce **`ADM.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/adm.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
