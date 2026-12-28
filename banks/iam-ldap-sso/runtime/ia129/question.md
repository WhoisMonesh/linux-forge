# SSSD Domain Profile: app (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: app (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/app.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/app.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/app.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/app.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
