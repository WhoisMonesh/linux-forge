# [Change Request] Kerberos Realm Config: gw (krb5)

Production change ticket **CR-5104** requires bringing **`Kerberos Realm Config: gw (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/gw.conf`
- **Required state:** Must enforce **`GW.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/gw.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
