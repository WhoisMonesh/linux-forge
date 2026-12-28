# SSSD Domain Profile: idx (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: idx (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/idx.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/idx.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/idx.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/idx.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
