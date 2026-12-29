# [Change Request] Kerberos Realm Config: cms (krb5)

Production change ticket **CR-1017** requires bringing **`Kerberos Realm Config: cms (krb5)`** back into baseline compliance.

- **Target config:** `/etc/krb5.conf.d/cms.conf`
- **Required state:** Must enforce **`CMS.INTERNAL`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/krb5.conf.d/cms.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
