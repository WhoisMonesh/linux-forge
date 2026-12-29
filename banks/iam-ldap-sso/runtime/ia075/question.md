# [Change Request] Kerberos Realm Config: boot (krb5)

Production change ticket **CR-6530** requires bringing **`Kerberos Realm Config: boot (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/boot.conf`
- **Required state:** Must enforce **`BOOT.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/boot.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
