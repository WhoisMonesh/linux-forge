# Apache ProxyPass Reverse for email

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for email`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-email.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-email.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9222/email`**.
- Preserve the rest of the existing file structure and verify the change before grading.
