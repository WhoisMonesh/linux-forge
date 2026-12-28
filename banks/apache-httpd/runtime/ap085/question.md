# Apache ProxyPass Reverse for events

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for events`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-events.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-events.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9224/events`**.
- Preserve the rest of the existing file structure and verify the change before grading.
