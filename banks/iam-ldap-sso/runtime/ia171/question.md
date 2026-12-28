# SSSD Domain Profile: ha (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: ha (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/ha.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/ha.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/ha.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/ha.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
