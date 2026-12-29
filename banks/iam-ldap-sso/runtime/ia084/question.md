# [Change Request] Kerberos Realm Config: cli (krb5)

Production change ticket **CR-5628** requires bringing **`Kerberos Realm Config: cli (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/cli.conf`
- **Required state:** Must enforce **`CLI.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/cli.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
