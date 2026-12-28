# SSSD Domain Profile: cli (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: cli (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/cli.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/cli.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/cli.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/cli.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
