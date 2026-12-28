# Apache ProxyPass Reverse for downloads

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for downloads`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-downloads.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-downloads.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9221/downloads`**.
- Preserve the rest of the existing file structure and verify the change before grading.
