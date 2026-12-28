# SSSD Domain Profile: gw (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: gw (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/gw.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/gw.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/gw.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/gw.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
