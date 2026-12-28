# SSSD Domain Profile: auth (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: auth (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/auth.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/auth.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/auth.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/auth.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
