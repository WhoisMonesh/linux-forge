# Kerberos Realm Config: app (krb5)

Configuration drift was detected during routine verification for **`Kerberos Realm Config: app (krb5)`**. A full configuration file is already staged at **`/etc/krb5.conf.d/app.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/krb5.conf.d/app.conf` and remediate the misconfigured/drifted setting so that it enforces **`APP.INTERNAL`**.
- Preserve the rest of the existing file structure and verify the change before grading.
