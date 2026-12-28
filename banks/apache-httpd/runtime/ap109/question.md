# Apache ProxyPass Reverse for links

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for links`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-links.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-links.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9248/links`**.
- Preserve the rest of the existing file structure and verify the change before grading.
