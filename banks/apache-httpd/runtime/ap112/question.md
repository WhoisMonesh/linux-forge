# Apache ProxyPass Reverse for maps

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for maps`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-maps.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-maps.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9251/maps`**.
- Preserve the rest of the existing file structure and verify the change before grading.
