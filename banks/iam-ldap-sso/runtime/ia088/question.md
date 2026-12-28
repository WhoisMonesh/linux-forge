# Kerberos Realm Config: cron (krb5)

Configuration drift was detected during routine verification for **`Kerberos Realm Config: cron (krb5)`**. A full configuration file is already staged at **`/etc/krb5.conf.d/cron.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/krb5.conf.d/cron.conf` and remediate the misconfigured/drifted setting so that it enforces **`CRON.INTERNAL`**.
- Preserve the rest of the existing file structure and verify the change before grading.
