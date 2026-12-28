# SSSD Domain Profile: log (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: log (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/log.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/log.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/log.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/log.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
