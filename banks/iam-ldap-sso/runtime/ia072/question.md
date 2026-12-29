# [Change Request] Kerberos Realm Config: batch (krb5)

Production change ticket **CR-6389** requires bringing **`Kerberos Realm Config: batch (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/batch.conf`
- **Required state:** Must enforce **`BATCH.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/batch.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
