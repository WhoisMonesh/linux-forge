# Kerberos Realm Config: log (krb5)

Configuration drift was detected during routine verification for **`Kerberos Realm Config: log (krb5)`**. A full configuration file is already staged at **`/etc/krb5.conf.d/log.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/krb5.conf.d/log.conf` and remediate the misconfigured/drifted setting so that it enforces **`LOG.INTERNAL`**.
- Preserve the rest of the existing file structure and verify the change before grading.
