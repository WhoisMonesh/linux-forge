# SSSD Domain Profile: batch (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: batch (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/batch.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/batch.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/batch.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/batch.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
