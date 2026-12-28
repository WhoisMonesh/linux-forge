# Kerberos Realm Config: key (krb5)

Configuration drift was detected during routine verification for **`Kerberos Realm Config: key (krb5)`**. A full configuration file is already staged at **`/etc/krb5.conf.d/key.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/krb5.conf.d/key.conf` and remediate the misconfigured/drifted setting so that it enforces **`KEY.INTERNAL`**.
- Preserve the rest of the existing file structure and verify the change before grading.
