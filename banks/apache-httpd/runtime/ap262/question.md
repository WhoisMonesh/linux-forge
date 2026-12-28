# Apache Security Headers & Limits for downloads

Traffic monitoring reported degraded or misrouted responses for **`Apache Security Headers & Limits for downloads`**. A full configuration file is already staged at **`/etc/apache2/conf-available/sec-downloads.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/sec-downloads.conf` and remediate the misconfigured/drifted setting so that it enforces **`Options -Indexes`**.
- Preserve the rest of the existing file structure and verify the change before grading.
