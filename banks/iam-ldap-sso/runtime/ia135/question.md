# SSSD Domain Profile: bill (sssd)

Configuration drift was detected during routine verification for **`SSSD Domain Profile: bill (sssd)`**. A full configuration file is already staged at **`/etc/sssd/conf.d/bill.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sssd/conf.d/bill.conf` and remediate the misconfigured/drifted setting so that it enforces **`[domain/bill.internal]`**.
- Enforce strict file permissions `0600` on `/etc/sssd/conf.d/bill.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
