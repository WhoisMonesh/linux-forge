# Kerberos Realm Config: cert (krb5)

Configuration drift was detected during routine verification for **`Kerberos Realm Config: cert (krb5)`**. A full configuration file is already staged at **`/etc/krb5.conf.d/cert.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/krb5.conf.d/cert.conf` and remediate the misconfigured/drifted setting so that it enforces **`CERT.INTERNAL`**.
- Preserve the rest of the existing file structure and verify the change before grading.
