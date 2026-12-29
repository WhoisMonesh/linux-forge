# [Change Request] Kerberos Realm Config: acct (krb5)

Production change ticket **CR-4151** requires bringing **`Kerberos Realm Config: acct (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/acct.conf`
- **Required state:** Must enforce **`ACCT.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/acct.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
