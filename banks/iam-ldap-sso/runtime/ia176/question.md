# SSSD Domain Profile: img (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: img (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/img.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/img.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/img.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/img.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
