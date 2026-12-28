# Apache ProxyPass Reverse for cms

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for cms`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-cms.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-cms.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9215/cms`**.
- Preserve the rest of the existing file structure and verify the change before grading.
