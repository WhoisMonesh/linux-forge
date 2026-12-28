# Raise Open File Limits for www-data

Configuration drift was detected during routine verification for **`Raise Open File Limits for www-data`**. A full configuration file is already staged at **`/etc/security/limits.d/www.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/security/limits.d/www.conf` and remediate the misconfigured/drifted setting so that it enforces **`www-data soft nofile 65536`**.
- Preserve the rest of the existing file structure and verify the change before grading.
