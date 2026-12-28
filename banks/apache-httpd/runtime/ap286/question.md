# Apache Security Headers & Limits for kiosk

Traffic monitoring reported degraded or misrouted responses for **`Apache Security Headers & Limits for kiosk`**. A full configuration file is already staged at **`/etc/apache2/conf-available/sec-kiosk.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/sec-kiosk.conf` and remediate the misconfigured/drifted setting so that it enforces **`Options -Indexes`**.
- Preserve the rest of the existing file structure and verify the change before grading.
