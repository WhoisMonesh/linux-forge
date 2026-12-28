# SSSD Domain Profile: key (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: key (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/key.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/key.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/key.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/key.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
