# SSSD Domain Profile: hr (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: hr (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/hr.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/hr.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/hr.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/hr.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
